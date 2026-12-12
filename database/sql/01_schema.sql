-- =====================================================================
-- Base de données RH-Management (PostgreSQL)
-- Générée à partir du diagramme de classes / MCD
-- Utilisation : psql -U postgres -c "CREATE DATABASE rh_management;"
--               psql -U postgres -d rh_management -f rh.sql
-- =====================================================================

CREATE TABLE service (
    id_service   SERIAL PRIMARY KEY,
    nom          VARCHAR(100) NOT NULL,
    description  TEXT,
    id_chef      INTEGER UNIQUE            -- "dirige" (FK ajoutée plus bas)
);

CREATE TABLE droit_acces (
    id_droit     SERIAL PRIMARY KEY,
    code         VARCHAR(50) NOT NULL UNIQUE,
    description  VARCHAR(255)
);

CREATE TABLE role (
    id_role      SERIAL PRIMARY KEY,
    libelle      VARCHAR(100) NOT NULL,
    description  VARCHAR(255)
);

-- "autorise" : Role 0..* <-> 0..* Droit_acces
CREATE TABLE role_droit_acces (
    id_role   INTEGER NOT NULL REFERENCES role(id_role) ON DELETE CASCADE,
    id_droit  INTEGER NOT NULL REFERENCES droit_acces(id_droit) ON DELETE CASCADE,
    PRIMARY KEY (id_role, id_droit)
);

CREATE TABLE candidat (
    id_candidat  SERIAL PRIMARY KEY,
    nom          VARCHAR(100) NOT NULL,
    prenom       VARCHAR(100) NOT NULL,
    email        VARCHAR(254) NOT NULL UNIQUE,
    telephone    VARCHAR(20)  NOT NULL,
    cv           VARCHAR(255)
);

CREATE TABLE employe (
    id_employe     SERIAL PRIMARY KEY,
    matricule      VARCHAR(20)  NOT NULL UNIQUE,
    nom            VARCHAR(100) NOT NULL,
    prenom         VARCHAR(100) NOT NULL,
    email          VARCHAR(254) NOT NULL UNIQUE,
    telephone      VARCHAR(20)  NOT NULL,
    poste          VARCHAR(100) NOT NULL,
    date_embauche  DATE NOT NULL,
    salaire_base   NUMERIC(12,2) NOT NULL CHECK (salaire_base >= 0),
    id_service     INTEGER REFERENCES service(id_service) ON DELETE SET NULL,   -- "appartient à"
    id_role        INTEGER REFERENCES role(id_role) ON DELETE SET NULL,         -- "a"
    id_candidat    INTEGER UNIQUE REFERENCES candidat(id_candidat) ON DELETE SET NULL  -- "devient"
);

ALTER TABLE service
    ADD CONSTRAINT fk_service_chef FOREIGN KEY (id_chef) REFERENCES employe(id_employe) ON DELETE SET NULL;

-- Héritage : Responsable_RH est un Employe
CREATE TABLE responsable_rh (
    id_employe           INTEGER PRIMARY KEY REFERENCES employe(id_employe) ON DELETE CASCADE,
    date_prise_fonction  DATE NOT NULL
);

-- "possède" : Employe 1 <-> 0..1 Compte
CREATE TABLE compte (
    id_compte          SERIAL PRIMARY KEY,
    id_employe         INTEGER NOT NULL UNIQUE REFERENCES employe(id_employe) ON DELETE CASCADE,
    login              VARCHAR(50)  NOT NULL UNIQUE,
    mot_de_passe_hash  VARCHAR(128) NOT NULL,
    statut             VARCHAR(20)  NOT NULL DEFAULT 'actif'
        CHECK (statut IN ('actif', 'désactivé')),
    date_creation      DATE NOT NULL DEFAULT CURRENT_DATE
);

-- "analyse"
CREATE TABLE besoin_personnel (
    id_besoin      SERIAL PRIMARY KEY,
    id_responsable INTEGER NOT NULL REFERENCES responsable_rh(id_employe),
    poste          VARCHAR(100) NOT NULL,
    nb_postes      INTEGER NOT NULL DEFAULT 1 CHECK (nb_postes > 0),
    justification  TEXT NOT NULL,
    priorite       VARCHAR(20) NOT NULL,
    date_analyse   DATE NOT NULL,
    statut         VARCHAR(20) NOT NULL DEFAULT 'en attente'
        CHECK (statut IN ('en attente', 'validé', 'rejeté'))
);

-- "publie" + "donne lieu à"
CREATE TABLE offre_emploi (
    id_offre          SERIAL PRIMARY KEY,
    id_responsable    INTEGER NOT NULL REFERENCES responsable_rh(id_employe),
    id_besoin         INTEGER REFERENCES besoin_personnel(id_besoin) ON DELETE SET NULL,  -- "donne lieu à" (0..1)
    titre             VARCHAR(200) NOT NULL,
    description       TEXT NOT NULL,
    profil_requis     TEXT NOT NULL,
    date_publication  DATE NOT NULL DEFAULT CURRENT_DATE,
    date_limite       DATE NOT NULL,
    statut            VARCHAR(20) NOT NULL DEFAULT 'ouverte'
        CHECK (statut IN ('ouverte', 'clôturée')),
    CHECK (date_limite >= date_publication)
);

-- "reçoit", "dépose", "examine"
CREATE TABLE candidature (
    id_candidature     SERIAL PRIMARY KEY,
    id_offre           INTEGER NOT NULL REFERENCES offre_emploi(id_offre) ON DELETE CASCADE,
    id_candidat        INTEGER NOT NULL REFERENCES candidat(id_candidat) ON DELETE CASCADE,
    id_responsable     INTEGER REFERENCES responsable_rh(id_employe) ON DELETE SET NULL,
    date_depot         DATE NOT NULL DEFAULT CURRENT_DATE,
    lettre_motivation  TEXT,
    statut             VARCHAR(20) NOT NULL DEFAULT 'déposée'
        CHECK (statut IN ('déposée', 'acceptée', 'refusée')),
    UNIQUE (id_offre, id_candidat)
);

-- "comprend", "gère"
CREATE TABLE entretien (
    id_entretien    SERIAL PRIMARY KEY,
    id_candidature  INTEGER NOT NULL REFERENCES candidature(id_candidature) ON DELETE CASCADE,
    id_responsable  INTEGER NOT NULL REFERENCES responsable_rh(id_employe),
    date_entretien  DATE NOT NULL,
    heure           TIME NOT NULL,
    lieu            VARCHAR(150) NOT NULL,
    type            VARCHAR(30)  NOT NULL,
    resultat        VARCHAR(100),
    statut          VARCHAR(20) NOT NULL DEFAULT 'planifié'
        CHECK (statut IN ('planifié', 'réalisé', 'annulé'))
);

-- "crée", "signe"
CREATE TABLE contrat (
    id_contrat      SERIAL PRIMARY KEY,
    id_responsable  INTEGER NOT NULL REFERENCES responsable_rh(id_employe),
    id_employe      INTEGER NOT NULL REFERENCES employe(id_employe) ON DELETE CASCADE,
    type            VARCHAR(20) NOT NULL,
    date_debut      DATE NOT NULL,
    date_fin        DATE,
    salaire         NUMERIC(12,2) NOT NULL CHECK (salaire >= 0),
    statut          VARCHAR(20) NOT NULL DEFAULT 'actif'
        CHECK (statut IN ('actif', 'renouvelé', 'résilié')),
    CHECK (date_fin IS NULL OR date_fin >= date_debut)
);

-- "demande", "valide"
CREATE TABLE permission (
    id_permission   SERIAL PRIMARY KEY,
    id_employe      INTEGER NOT NULL REFERENCES employe(id_employe) ON DELETE CASCADE,
    id_responsable  INTEGER REFERENCES responsable_rh(id_employe) ON DELETE SET NULL,
    motif           VARCHAR(255) NOT NULL,
    date_demande    DATE NOT NULL DEFAULT CURRENT_DATE,
    date_debut      DATE NOT NULL,
    date_fin        DATE NOT NULL,
    statut          VARCHAR(20) NOT NULL DEFAULT 'en attente'
        CHECK (statut IN ('en attente', 'acceptée', 'refusée')),
    CHECK (date_fin >= date_debut)
);

CREATE TABLE periode_paie (
    id_periode  SERIAL PRIMARY KEY,
    mois        SMALLINT NOT NULL CHECK (mois BETWEEN 1 AND 12),
    annee       SMALLINT NOT NULL,
    date_debut  DATE NOT NULL,
    date_fin    DATE NOT NULL,
    statut      VARCHAR(20) NOT NULL DEFAULT 'ouverte'
        CHECK (statut IN ('ouverte', 'clôturée')),
    UNIQUE (mois, annee),
    CHECK (date_fin >= date_debut)
);

-- "effectue"
CREATE TABLE heure_sup (
    id_heure_sup     SERIAL PRIMARY KEY,
    id_employe       INTEGER NOT NULL REFERENCES employe(id_employe) ON DELETE CASCADE,
    date             DATE NOT NULL,
    nb_heures        NUMERIC(5,2) NOT NULL CHECK (nb_heures > 0),
    taux_majoration  NUMERIC(4,2) NOT NULL,
    statut           VARCHAR(20) NOT NULL DEFAULT 'en attente'
        CHECK (statut IN ('en attente', 'validée'))
);

-- "génère", "reçoit", "regroupe"
CREATE TABLE bulletin_paie (
    id_bulletin         SERIAL PRIMARY KEY,
    id_responsable      INTEGER NOT NULL REFERENCES responsable_rh(id_employe),
    id_employe          INTEGER NOT NULL REFERENCES employe(id_employe) ON DELETE CASCADE,
    id_periode          INTEGER NOT NULL REFERENCES periode_paie(id_periode),
    salaire_brut        NUMERIC(12,2) NOT NULL,
    total_primes        NUMERIC(12,2) NOT NULL DEFAULT 0,
    total_retenues      NUMERIC(12,2) NOT NULL DEFAULT 0,
    montant_heures_sup  NUMERIC(12,2) NOT NULL DEFAULT 0,
    cotisations         NUMERIC(12,2) NOT NULL DEFAULT 0,
    salaire_net         NUMERIC(12,2) NOT NULL DEFAULT 0,
    statut              VARCHAR(20) NOT NULL DEFAULT 'brouillon'
        CHECK (statut IN ('brouillon', 'validé')),
    date_validation     DATE,
    UNIQUE (id_employe, id_periode)
);

-- "contient"
CREATE TABLE element_paie (
    id_element   SERIAL PRIMARY KEY,
    id_bulletin  INTEGER NOT NULL REFERENCES bulletin_paie(id_bulletin) ON DELETE CASCADE,
    libelle      VARCHAR(150) NOT NULL,
    type         VARCHAR(20)  NOT NULL,      -- Prime / Retenue / Cotisation
    montant      NUMERIC(12,2) NOT NULL
);

CREATE TABLE tableau_de_bord (
    id_tableau                 SERIAL PRIMARY KEY,
    id_responsable             INTEGER NOT NULL REFERENCES responsable_rh(id_employe),  -- "consulte"
    nb_employes                INTEGER NOT NULL DEFAULT 0,
    nb_candidatures            INTEGER NOT NULL DEFAULT 0,
    nb_permissions_en_attente  INTEGER NOT NULL DEFAULT 0,
    masse_salariale            NUMERIC(14,2) NOT NULL DEFAULT 0,
    date_actualisation         TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Index sur les clés étrangères les plus utilisées
CREATE INDEX idx_offre_besoin ON offre_emploi(id_besoin);
CREATE INDEX idx_candidature_offre   ON candidature(id_offre);
CREATE INDEX idx_candidature_candidat ON candidature(id_candidat);
CREATE INDEX idx_contrat_employe     ON contrat(id_employe);
CREATE INDEX idx_permission_employe  ON permission(id_employe);
CREATE INDEX idx_bulletin_employe    ON bulletin_paie(id_employe);
CREATE INDEX idx_bulletin_periode    ON bulletin_paie(id_periode);
CREATE INDEX idx_element_bulletin    ON element_paie(id_bulletin);
