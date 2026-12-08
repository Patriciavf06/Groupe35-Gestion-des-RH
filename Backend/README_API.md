# API RH-Management (V1)

## Démarrage
1. Créer `Backend/.env` à partir de `.env.example`.
2. Installer : `pip install -r requirements.txt`.
3. Démarrer PostgreSQL et vérifier que la base contient le schéma `database/rh_management_schema_v1.sql`.
4. Depuis `Backend/` : `python manage.py check` puis `python manage.py runserver`.

Les modèles RH sont `managed = False` : Django ne crée ni ne modifie les 19 tables métier. Ne pas lancer `makemigrations` pour ces modèles.

## Authentification
- `POST /api/auth/login/` `{ "email": "...", "password": "..." }`
- `GET /api/auth/me/` avec `Authorization: Bearer <access>`
- `POST /api/auth/refresh/` `{ "refresh": "..." }`
- `GET /api/health/` vérifie API et PostgreSQL.

## Ressources REST
Toutes les routes CRUD sont sous `/api/` : `services`, `employes`, `candidats`, `offres`, `candidatures`, `entretiens`, `besoins`, `contrats`, `affectations`, `permissions`, `periodes-paie`, `heures-sup`, `bulletins`, `elements-paie`, `roles`, `droits`. Chaque collection accepte GET/POST et chaque élément GET/PUT/PATCH/DELETE. Les comptes sont exposés en lecture via `/api/comptes/` sans champ de mot de passe.

Actions métier : `POST /api/candidatures/{id}/change_stage/`, `POST /api/permissions/{id}/decide/`, `POST /api/besoins/{id}/decide/`, `POST /api/heures-sup/{id}/decide/`, `POST /api/bulletins/generate/` avec `id_periode`.

## Important pour la démonstration
La génération V1 de paie utilise le salaire de base et les montants d'heures supplémentaires déjà validées. Les retenues, cotisations et primes restent à zéro faute de barème chiffré fourni dans le schéma. Ce calcul est donc une base technique de démonstration, pas un calcul légal complet de paie camerounaise. Les droits fins et les règles de validation devront être durcis avant mise en production.
