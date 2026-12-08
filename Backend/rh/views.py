from decimal import Decimal
from django.db.models import Count, Sum
from django.utils import timezone
from rest_framework import viewsets, status
from rest_framework.decorators import action
from rest_framework.permissions import IsAuthenticated, AllowAny
from rest_framework.response import Response
from rest_framework.views import APIView
from rest_framework.exceptions import ValidationError, PermissionDenied
from accounts.permissions import RolePermission
from . import models
from .serializers import SERIALIZERS, CompteSerializer
from .permissions import ModuleAccess

class ResourceViewSet(viewsets.ModelViewSet):
    permission_classes=[IsAuthenticated, ModuleAccess, RolePermission]
    resource = None
    def get_queryset(self):
        model, pk = __import__("rh.serializers", fromlist=["MODEL_FIELDS"]).MODEL_FIELDS[self.resource]
        qs=model.objects.all()
        # Isolation du chef de service : ses données RH sont limitées à son service.
        user=self.request.user
        if getattr(user,"role","")=="Chef de service" and getattr(user,"employe_id",None):
            employe=models.Employes.objects.filter(pk=user.employe_id).first()
            if employe and self.resource in {"employes","permissions","contrats","affectations","heures-sup","bulletins"}:
                qs=qs.filter(id_employe__id_service_id=employe.id_service_id) if self.resource!="employes" else qs.filter(id_service_id=employe.id_service_id)
            if self.resource=="besoins": qs=qs.filter(id_service_id=employe.id_service_id if employe else -1)
        if getattr(user,"role","")=="Employé" and getattr(user,"employe_id",None):
            if self.resource in {"permissions", "heures-sup", "contrats", "affectations", "bulletins"}: qs=qs.filter(id_employe_id=user.employe_id)
            if self.resource=="employes": qs=qs.filter(pk=user.employe_id)
        if self.resource=="candidats" and getattr(user,"role","")=="Candidat":
            qs=qs.filter(pk=getattr(user.compte,"id_candidat_id",None))
        if self.resource=="candidatures" and getattr(user,"role","")=="Candidat":
            qs=qs.filter(id_candidat_id=getattr(user.compte,"id_candidat_id",None))
        return qs
    def get_serializer_class(self):
        if self.resource=="comptes": return CompteSerializer
        return SERIALIZERS[self.resource]
    def create(self, request, *args, **kwargs):
        if self.resource == "comptes": raise PermissionDenied("La création des comptes doit passer par le processus sécurisé d'administration.")
        return super().create(request, *args, **kwargs)
    def update(self, request, *args, **kwargs):
        if self.resource == "comptes": raise PermissionDenied("Modification des comptes non disponible via cette route.")
        return super().update(request, *args, **kwargs)
    def destroy(self, request, *args, **kwargs):
        if self.resource == "comptes": raise PermissionDenied("Suppression des comptes non disponible via cette route.")
        return super().destroy(request, *args, **kwargs)
    @action(detail=True, methods=["post"])
    def change_stage(self, request, pk=None):
        if self.resource!="candidatures": raise ValidationError("Action non disponible.")
        obj=self.get_object(); stage=request.data.get("etape")
        allowed={"recue","preselection","entretien","retenue","rejetee","retiree"}
        if stage not in allowed: raise ValidationError({"etape":"Étape invalide."})
        obj.etape=stage; obj.commentaire_rh=request.data.get("commentaire_rh",obj.commentaire_rh); obj.save(update_fields=["etape","commentaire_rh"]); return Response(self.get_serializer(obj).data)
    @action(detail=True, methods=["post"])
    def decide(self, request, pk=None):
        obj=self.get_object(); statut=request.data.get("statut")
        if self.resource=="permissions":
            if statut not in {"validee","refusee"}: raise ValidationError("Statut attendu : validee ou refusee.")
            obj.statut=statut; obj.traitee_par_id=getattr(request.user,"employe_id",None); obj.date_decision=timezone.now(); obj.save(update_fields=["statut","traitee_par_id","date_decision"])
        elif self.resource=="besoins":
            if statut not in {"en_analyse","accepte","refuse","pourvu"}: raise ValidationError("Statut de besoin invalide.")
            obj.statut=statut; obj.analyse_rh=request.data.get("analyse_rh",obj.analyse_rh); obj.date_decision=timezone.localdate(); obj.save(update_fields=["statut","analyse_rh","date_decision"])
        elif self.resource=="heures-sup":
            if statut not in {"validee","refusee"}: raise ValidationError("Statut invalide.")
            obj.statut=statut; obj.valide_par_id=getattr(request.user,"employe_id",None); obj.save(update_fields=["statut","valide_par_id"])
        else: raise ValidationError("Décision non disponible pour cette ressource.")
        return Response(self.get_serializer(obj).data)
    @action(detail=False, methods=["post"])
    def generate(self, request):
        if self.resource!="bulletins": raise ValidationError("Action non disponible.")
        periode_id=request.data.get("id_periode")
        if not periode_id: raise ValidationError({"id_periode":"Ce champ est obligatoire."})
        periode=models.PeriodesPaie.objects.filter(pk=periode_id).first()
        if not periode: raise ValidationError({"id_periode":"Période introuvable."})
        if periode.statut!="ouverte": raise ValidationError("La période de paie doit être ouverte.")
        employes=models.Employes.objects.filter(statut="actif")
        created=[]
        for emp in employes:
            if models.BulletinsPaie.objects.filter(id_employe=emp,id_periode=periode).exists(): continue
            heures=models.HeuresSup.objects.filter(id_employe=emp,id_periode=periode,statut="validee").aggregate(total=Sum("montant"))["total"] or Decimal("0")
            brut=emp.salaire_base; net=brut+heures
            b=models.BulletinsPaie.objects.create(id_employe=emp,id_periode=periode,salaire_brut=brut,total_primes=0,total_heures_sup=heures,total_retenues=0,total_cotisations=0,salaire_net=net,statut="genere",date_generation=timezone.now())
            created.append(b)
        return Response({"created":len(created),"message":f"{len(created)} bulletin(s) généré(s)."},status=status.HTTP_201_CREATED)

class DashboardView(APIView):
    permission_classes=[IsAuthenticated]
    def get(self,request):
        if getattr(request.user, "role", "") not in {"Responsable RH", "Administrateur", "Chef de service"}:
            raise PermissionDenied("Ce tableau de bord n’est pas accessible à ce rôle.")
        employes=models.Employes.objects.filter(statut="actif")
        candidatures=models.Candidatures.objects.all()
        permissions=models.Permissions.objects.filter(statut="soumise")
        if getattr(request.user, "role", "") == "Chef de service" and getattr(request.user, "employe_id", None):
            chef=models.Employes.objects.filter(pk=request.user.employe_id).first()
            if chef:
                employes=employes.filter(id_service_id=chef.id_service_id)
                permissions=permissions.filter(id_employe__id_service_id=chef.id_service_id)
        masse=models.BulletinsPaie.objects.aggregate(total=Sum("salaire_net"))["total"] or 0
        return Response({"effectif":employes.count(),"candidatures":candidatures.count(),"permissions_en_attente":permissions.count(),"masse_salariale":masse,"repartition_services":list(employes.values("id_service__nom").annotate(total=Count("id_employe")).order_by("id_service__nom")),"candidatures_recentes":list(candidatures.select_related("id_offre","id_candidat").order_by("-date_candidature").values("id_candidature","id_offre__titre","id_candidat__nom","id_candidat__prenom","date_candidature","etape")[:8])})

class HealthView(APIView):
    permission_classes=[AllowAny]
    authentication_classes=[]
    def get(self,request):
        from django.db import connection
        try:
            with connection.cursor() as c: c.execute("SELECT 1")
            db="ok"
        except Exception: db="error"
        return Response({"api":"ok","database":db})
