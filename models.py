"""
Modèles Django adaptés à la base PostgreSQL RH-Management (fichier 01_schema.sql).

IMPORTANT
- Les tables existent déjà : tous les modèles sont en `managed = False`.
  Ne PAS lancer `makemigrations` / `migrate` pour l'application `rh` : Django ne doit pas créer ni modifier ces tables.
- Les noms de colonnes sont conservés avec `db_column` ; les clés étrangères portent le nom de
  l'entité (ex. `contrat.employe` correspond à la colonne `id_employe`).
- Nécessite Django >= 5.2 (clé primaire composite de `RoleDroitAcces`) et le pilote `psycopg`.
- Les statuts sont contrôlés par des contraintes CHECK dans la base (voir dictionnaire de données).
- Fichier généré avec `manage.py inspectdb` sur la base de référence, puis nettoyé.
"""
from django.db import models


class BesoinPersonnel(models.Model):
    id_besoin = models.AutoField(primary_key=True)
    responsable = models.ForeignKey('ResponsableRh', models.DO_NOTHING, db_column='id_responsable')
    poste = models.CharField(max_length=100)
    nb_postes = models.IntegerField()
    justification = models.TextField()
    priorite = models.CharField(max_length=20)
    date_analyse = models.DateField()
    statut = models.CharField(max_length=20)

    class Meta:
        managed = False
        db_table = 'besoin_personnel'


class BulletinPaie(models.Model):
    id_bulletin = models.AutoField(primary_key=True)
    responsable = models.ForeignKey('ResponsableRh', models.DO_NOTHING, db_column='id_responsable')
    employe = models.ForeignKey('Employe', models.CASCADE, db_column='id_employe')
    periode = models.ForeignKey('PeriodePaie', models.DO_NOTHING, db_column='id_periode')
    salaire_brut = models.DecimalField(max_digits=12, decimal_places=2)
    total_primes = models.DecimalField(max_digits=12, decimal_places=2)
    total_retenues = models.DecimalField(max_digits=12, decimal_places=2)
    montant_heures_sup = models.DecimalField(max_digits=12, decimal_places=2)
    cotisations = models.DecimalField(max_digits=12, decimal_places=2)
    salaire_net = models.DecimalField(max_digits=12, decimal_places=2)
    statut = models.CharField(max_length=20)
    date_validation = models.DateField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'bulletin_paie'
        unique_together = (('employe', 'periode'),)


class Candidat(models.Model):
    id_candidat = models.AutoField(primary_key=True)
    nom = models.CharField(max_length=100)
    prenom = models.CharField(max_length=100)
    email = models.CharField(unique=True, max_length=254)
    telephone = models.CharField(max_length=20)
    cv = models.CharField(max_length=255, blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'candidat'


class Candidature(models.Model):
    id_candidature = models.AutoField(primary_key=True)
    offre = models.ForeignKey('OffreEmploi', models.CASCADE, db_column='id_offre')
    candidat = models.ForeignKey(Candidat, models.CASCADE, db_column='id_candidat')
    responsable = models.ForeignKey('ResponsableRh', models.SET_NULL, db_column='id_responsable', blank=True, null=True)
    date_depot = models.DateField()
    lettre_motivation = models.TextField(blank=True, null=True)
    statut = models.CharField(max_length=20)

    class Meta:
        managed = False
        db_table = 'candidature'
        unique_together = (('offre', 'candidat'),)


class Compte(models.Model):
    id_compte = models.AutoField(primary_key=True)
    employe = models.OneToOneField('Employe', models.CASCADE, db_column='id_employe')
    login = models.CharField(unique=True, max_length=50)
    mot_de_passe_hash = models.CharField(max_length=128)
    statut = models.CharField(max_length=20)
    date_creation = models.DateField()

    class Meta:
        managed = False
        db_table = 'compte'


class Contrat(models.Model):
    id_contrat = models.AutoField(primary_key=True)
    responsable = models.ForeignKey('ResponsableRh', models.DO_NOTHING, db_column='id_responsable')
    employe = models.ForeignKey('Employe', models.CASCADE, db_column='id_employe')
    type = models.CharField(max_length=20)
    date_debut = models.DateField()
    date_fin = models.DateField(blank=True, null=True)
    salaire = models.DecimalField(max_digits=12, decimal_places=2)
    statut = models.CharField(max_length=20)

    class Meta:
        managed = False
        db_table = 'contrat'


class DroitAcces(models.Model):
    id_droit = models.AutoField(primary_key=True)
    code = models.CharField(unique=True, max_length=50)
    description = models.CharField(max_length=255, blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'droit_acces'


class ElementPaie(models.Model):
    id_element = models.AutoField(primary_key=True)
    bulletin = models.ForeignKey(BulletinPaie, models.CASCADE, db_column='id_bulletin')
    libelle = models.CharField(max_length=150)
    type = models.CharField(max_length=20)
    montant = models.DecimalField(max_digits=12, decimal_places=2)

    class Meta:
        managed = False
        db_table = 'element_paie'


class Employe(models.Model):
    id_employe = models.AutoField(primary_key=True)
    matricule = models.CharField(unique=True, max_length=20)
    nom = models.CharField(max_length=100)
    prenom = models.CharField(max_length=100)
    email = models.CharField(unique=True, max_length=254)
    telephone = models.CharField(max_length=20)
    poste = models.CharField(max_length=100)
    date_embauche = models.DateField()
    salaire_base = models.DecimalField(max_digits=12, decimal_places=2)
    service = models.ForeignKey('Service', models.SET_NULL, db_column='id_service', blank=True, null=True)
    role = models.ForeignKey('Role', models.SET_NULL, db_column='id_role', blank=True, null=True)
    candidat = models.OneToOneField(Candidat, models.SET_NULL, db_column='id_candidat', blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'employe'


class Entretien(models.Model):
    id_entretien = models.AutoField(primary_key=True)
    candidature = models.ForeignKey(Candidature, models.CASCADE, db_column='id_candidature')
    responsable = models.ForeignKey('ResponsableRh', models.DO_NOTHING, db_column='id_responsable')
    date_entretien = models.DateField()
    heure = models.TimeField()
    lieu = models.CharField(max_length=150)
    type = models.CharField(max_length=30)
    resultat = models.CharField(max_length=100, blank=True, null=True)
    statut = models.CharField(max_length=20)

    class Meta:
        managed = False
        db_table = 'entretien'


class HeureSup(models.Model):
    id_heure_sup = models.AutoField(primary_key=True)
    employe = models.ForeignKey(Employe, models.CASCADE, db_column='id_employe')
    date = models.DateField()
    nb_heures = models.DecimalField(max_digits=5, decimal_places=2)
    taux_majoration = models.DecimalField(max_digits=4, decimal_places=2)
    statut = models.CharField(max_length=20)

    class Meta:
        managed = False
        db_table = 'heure_sup'


class OffreEmploi(models.Model):
    id_offre = models.AutoField(primary_key=True)
    responsable = models.ForeignKey('ResponsableRh', models.DO_NOTHING, db_column='id_responsable')
    besoin = models.ForeignKey(BesoinPersonnel, models.SET_NULL, db_column='id_besoin', blank=True, null=True)
    titre = models.CharField(max_length=200)
    description = models.TextField()
    profil_requis = models.TextField()
    date_publication = models.DateField()
    date_limite = models.DateField()
    statut = models.CharField(max_length=20)

    class Meta:
        managed = False
        db_table = 'offre_emploi'


class PeriodePaie(models.Model):
    id_periode = models.AutoField(primary_key=True)
    mois = models.SmallIntegerField()
    annee = models.SmallIntegerField()
    date_debut = models.DateField()
    date_fin = models.DateField()
    statut = models.CharField(max_length=20)

    class Meta:
        managed = False
        db_table = 'periode_paie'
        unique_together = (('mois', 'annee'),)


class Permission(models.Model):
    id_permission = models.AutoField(primary_key=True)
    employe = models.ForeignKey(Employe, models.CASCADE, db_column='id_employe')
    responsable = models.ForeignKey('ResponsableRh', models.SET_NULL, db_column='id_responsable', blank=True, null=True)
    motif = models.CharField(max_length=255)
    date_demande = models.DateField()
    date_debut = models.DateField()
    date_fin = models.DateField()
    statut = models.CharField(max_length=20)

    class Meta:
        managed = False
        db_table = 'permission'


class ResponsableRh(models.Model):
    employe = models.OneToOneField(Employe, models.CASCADE, db_column='id_employe', primary_key=True)
    date_prise_fonction = models.DateField()

    class Meta:
        managed = False
        db_table = 'responsable_rh'


class Role(models.Model):
    id_role = models.AutoField(primary_key=True)
    libelle = models.CharField(max_length=100)
    description = models.CharField(max_length=255, blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'role'


class RoleDroitAcces(models.Model):
    pk = models.CompositePrimaryKey('role', 'droit')
    role = models.ForeignKey(Role, models.CASCADE, db_column='id_role')
    droit = models.ForeignKey(DroitAcces, models.CASCADE, db_column='id_droit')

    class Meta:
        managed = False
        db_table = 'role_droit_acces'


class Service(models.Model):
    id_service = models.AutoField(primary_key=True)
    nom = models.CharField(max_length=100)
    description = models.TextField(blank=True, null=True)
    chef = models.OneToOneField(Employe, models.SET_NULL, related_name='service_dirige', db_column='id_chef', blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'service'


class TableauDeBord(models.Model):
    id_tableau = models.AutoField(primary_key=True)
    responsable = models.ForeignKey(ResponsableRh, models.DO_NOTHING, db_column='id_responsable')
    nb_employes = models.IntegerField()
    nb_candidatures = models.IntegerField()
    nb_permissions_en_attente = models.IntegerField()
    masse_salariale = models.DecimalField(max_digits=14, decimal_places=2)
    date_actualisation = models.DateTimeField()

    class Meta:
        managed = False
        db_table = 'tableau_de_bord'
