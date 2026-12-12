# Base de données – RH-Management

Base **PostgreSQL** de l'application de gestion des ressources humaines : 19 tables, clés étrangères, contraintes d'unicité et de contrôle (CHECK).

## Contenu du dossier

| Fichier | Rôle |
|---|---|
| `sql/01_schema.sql` | Création des 19 tables (à exécuter en premier) |
| `sql/02_donnees_test.sql` | Jeu de données fictives : 897 lignes (à exécuter en second, une seule fois) |
| `backup/rh_management_backup.sql` | Sauvegarde complète (structure + données) faite avec pgAdmin, PostgreSQL 18.4 |
| `sql/migrations/` | Modifications à appliquer **uniquement** sur une base créée avant leur date (voir ci-dessous) |
| `docs/diagramme_de_classes.drawio` | Diagramme de classes (ouvrir avec draw.io) |
| `docs/diagrammes_de_sequence.drawio` | 8 diagrammes de séquence |
| `docs/MCD_RH_Management.*` | Modèle conceptuel de données |
| `docs/MLD_MERISE.pdf` / `.docx` | Modèle logique de données (méthode MERISE) |

## Deux façons d'installer la base (choisir l'une OU l'autre)

- **Méthode A – depuis les scripts** (toutes versions de PostgreSQL ≥ 13) : `sql/01_schema.sql` puis `sql/02_donnees_test.sql`.
- **Méthode B – depuis la sauvegarde** : `backup/rh_management_backup.sql` (une seule étape). Elle a été produite par PostgreSQL **18.4** ; avec une version plus ancienne, elle peut échouer (lignes `\restrict` ou `SET transaction_timeout`). Dans ce cas, utiliser la méthode A.

Ne pas combiner les deux méthodes sur la même base.

## Installation (méthode A)

Prérequis : PostgreSQL installé (version 13 ou plus récente).

### Avec la ligne de commande

```bash
psql -U postgres -c "CREATE DATABASE rh_management;"
psql -U postgres -d rh_management -f sql/01_schema.sql
psql -U postgres -d rh_management -f sql/02_donnees_test.sql
```

### Avec pgAdmin

1. Clic droit sur *Databases* > *Create* > *Database…* : nom `rh_management`.
2. Clic droit sur `rh_management` > *Query Tool*, ouvrir `sql/01_schema.sql`, puis exécuter (F5).
3. Faire de même avec `sql/02_donnees_test.sql`.

### Vérification

```sql
SELECT COUNT(*) FROM employe;          -- 60
SELECT COUNT(*) FROM tableau_de_bord;  -- 1
```

## Migrations

`sql/migrations/001_tableau_de_bord_id_responsable.sql` ajoute la colonne `id_responsable` à `tableau_de_bord` (association « consulte » entre Responsable_RH et Tableau_de_bord). Elle est **déjà incluse** dans `01_schema.sql` : ne l'exécuter que si votre base a été créée avec une ancienne version du schéma.

## Remarques pour le backend (Django)

- Le schéma est la référence : les modèles Django doivent s'y adapter (`managed = False` dans `Meta`) et ne pas le recréer.
- `tableau_de_bord.id_responsable` est obligatoire (NOT NULL).
- `service.id_chef` et `employe.id_service` se référencent mutuellement : créer le service avec `id_chef` nul, puis le renseigner.
- Statuts autorisés : voir les contraintes CHECK dans `01_schema.sql` ou la section 7 du MLD.

## Connexion (exemple Django)

```python
DATABASES = {
    "default": {
        "ENGINE": "django.db.backends.postgresql",
        "NAME": "rh_management",
        "USER": "postgres",
        "PASSWORD": "<votre mot de passe>",   # à mettre dans un fichier .env, jamais sur GitHub
        "HOST": "localhost",
        "PORT": "5432",
    }
}
```

## Restauration de la sauvegarde (méthode B)

```bash
psql -U postgres -c "CREATE DATABASE rh_management;"
psql -U postgres -d rh_management -f backup/rh_management_backup.sql
```
