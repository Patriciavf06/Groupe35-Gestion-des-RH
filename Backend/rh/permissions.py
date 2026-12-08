from rest_framework.permissions import BasePermission
class ModuleAccess(BasePermission):
    def has_permission(self, request, view):
        if not getattr(request.user, "is_authenticated", False): return False
        role=getattr(request.user,"role","")
        resource=getattr(view,"resource","")
        if role == "Administrateur": return True
        if resource in {"comptes", "roles", "droits"}: return role == "Responsable RH"
        if resource in {"employes", "services", "offres", "candidatures", "entretiens", "besoins", "contrats", "affectations", "permissions", "periodes-paie", "heures-sup", "bulletins", "elements-paie"}: return role in {"Responsable RH", "Chef de service", "Employé", "Candidat"}
        return True
