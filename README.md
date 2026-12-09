# RH Management – Groupe 35

Application web de gestion RH : frontend React/Vite, API Django REST Framework et base PostgreSQL existante.

## 1. Préparer PostgreSQL

1. Créer une base PostgreSQL nommée `rh_management`.
2. Exécuter `database/rh_management_schema_v1.sql` dans cette base.
3. Charger le jeu de données de test fourni par l'équipe (897 lignes annoncées dans le cahier des charges), s'il est disponible séparément.
4. Vérifier qu'au moins un compte actif existe dans `comptes`, qu'il est associé à un rôle et que `mot_de_passe_hash` contient un hash Django (`make_password`), pas un mot de passe en clair.

> L'archive fournie contient le schéma SQL mais pas de script d'insertion du jeu de test ni de mots de passe de démonstration. L'application ne crée donc pas de faux comptes. La connexion utilise les comptes réellement présents dans PostgreSQL.

## 2. Démarrer le backend

```powershell
cd Backend
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
Copy-Item .env.example .env
```

Renseigner `DB_NAME`, `DB_USER`, `DB_PASSWORD`, `DB_HOST` et `DB_PORT` dans `Backend/.env`, puis :

```powershell
python manage.py check
python manage.py test accounts rh
python manage.py runserver
```

L'API est disponible sur `http://127.0.0.1:8000/api/` et le contrôle de santé sur `/api/health/`.

Les modèles métier utilisent `managed = False` : ne pas exécuter de migrations Django pour créer ou modifier les tables RH.

## 3. Démarrer le frontend

Dans un autre terminal :

```powershell
cd frontend
npm ci
Copy-Item .env.example .env
npm run dev
```

Par défaut, Vite appelle `http://127.0.0.1:8000/api/`. Modifier `VITE_API_URL` dans `frontend/.env` si nécessaire.

## 4. Pages et navigation intégrées

L'interface comporte une navigation latérale filtrée selon le rôle et les pages suivantes :

1. Connexion sécurisée.
2. Tableau de bord avec indicateurs, effectifs par service et candidatures par étape.
3. Offres d'emploi : création, publication/clôture, consultation et candidature.
4. Candidatures : suivi et changement d'étape par le RH.
5. Entretiens : planification et consultation des rendez-vous.
6. Besoins en personnel : expression par le chef de service et décision RH.
7. Personnel et contrats : consultation des employés, création des contrats et affectations.
8. Permissions et heures supplémentaires : demande, déclaration et validation selon le rôle.
9. Paie et bulletins : ouverture des périodes, génération des bulletins, ajout d'éléments et recalcul du net.
10. Espace employé : consultation des contrats, permissions et bulletins personnels.
11. Droit du travail et conformité : repères légaux cités dans le cahier des charges.

Les routes React sont protégées et les menus sont adaptés au rôle : Responsable RH, Administrateur, Chef de service, Employé ou Candidat. Les contrôles côté Django restent la référence de sécurité.

## 5. Sécurité et limites

- Les autorisations sont vérifiées côté Django, indépendamment des menus React.
- Les candidats ne voient que les offres publiées, leurs candidatures et leurs entretiens.
- Les employés ne voient que leurs propres données personnelles autorisées.
- Les chefs de service sont limités aux données de leur service pour les ressources concernées.
- La génération initiale des bulletins reprend le salaire de base et les heures supplémentaires validées ; les primes, retenues et cotisations peuvent ensuite être ajoutées comme éléments de paie. Les règles réglementaires de calcul doivent être validées par l'équipe avant une utilisation réelle.
- Le référentiel juridique est informatif et doit être vérifié sur les textes officiels à jour.
- Utiliser exclusivement des données fictives en recette. Ne pas exposer le serveur de développement sur Internet.

## 6. Vérifications réalisées sur cette livraison

- Compilation syntaxique Python : réussie.
- Analyse syntaxique des fichiers JSX : réussie.
- Vérification des imports relatifs du frontend : aucune dépendance locale manquante détectée.
- Le build Vite, les tests Django et la connexion effective à PostgreSQL doivent encore être exécutés sur le poste de développement après installation des dépendances et configuration de la base.
