-- =====================================================================
-- RH-Management : requêtes et vues de test
-- À exécuter APRÈS 01_schema.sql et 02_donnees_test.sql.
-- Les vues peuvent être utilisées directement par le backend (SELECT * FROM v_...).
-- =====================================================================

-- ---------------------------------------------------------------------
-- VUES
-- ---------------------------------------------------------------------

-- 1. Offres d'emploi ouvertes, avec le nombre de candidatures reçues
CREATE OR REPLACE VIEW v_offres_ouvertes AS
SELECT o.id_offre, o.titre, o.date_publication, o.date_limite,
       COUNT(c.id_candidature) AS nb_candidatures
FROM offre_emploi o
LEFT JOIN candidature c ON c.id_offre = o.id_offre
WHERE o.statut = 'ouverte'
GROUP BY o.id_offre, o.titre, o.date_publication, o.date_limite;

-- 2. Masse salariale par service (salaires de base)
CREATE OR REPLACE VIEW v_masse_salariale_service AS
SELECT COALESCE(s.nom, 'Sans service') AS service,
       COUNT(e.id_employe)             AS nb_employes,
       SUM(e.salaire_base)             AS masse_salariale
FROM employe e
LEFT JOIN service s ON s.id_service = e.id_service
GROUP BY COALESCE(s.nom, 'Sans service');

-- 3. Bulletins de paie avec employé, service et période
CREATE OR REPLACE VIEW v_bulletins_detail AS
SELECT b.id_bulletin, p.annee, p.mois,
       e.matricule, e.nom || ' ' || e.prenom AS employe,
       s.nom AS service,
       b.salaire_brut, b.total_primes, b.montant_heures_sup,
       b.total_retenues, b.cotisations, b.salaire_net, b.statut
FROM bulletin_paie b
JOIN employe e      ON e.id_employe = b.id_employe
JOIN periode_paie p ON p.id_periode = b.id_periode
LEFT JOIN service s ON s.id_service = e.id_service;

-- 4. Permissions en attente de validation
CREATE OR REPLACE VIEW v_permissions_en_attente AS
SELECT pe.id_permission, e.matricule, e.nom || ' ' || e.prenom AS employe,
       s.nom AS service, pe.motif, pe.date_debut, pe.date_fin
FROM permission pe
JOIN employe e      ON e.id_employe = pe.id_employe
LEFT JOIN service s ON s.id_service = e.id_service
WHERE pe.statut = 'en attente';

-- 5. Candidatures avec leur offre, leur candidat et leur dernier entretien
CREATE OR REPLACE VIEW v_candidatures_detail AS
SELECT c.id_candidature, o.titre AS offre,
       ca.nom || ' ' || ca.prenom AS candidat,
       c.date_depot, c.statut AS statut_candidature,
       en.date_entretien, en.statut AS statut_entretien
FROM candidature c
JOIN offre_emploi o ON o.id_offre = c.id_offre
JOIN candidat ca    ON ca.id_candidat = c.id_candidat
LEFT JOIN LATERAL (
    SELECT e.date_entretien, e.statut
    FROM entretien e
    WHERE e.id_candidature = c.id_candidature
    ORDER BY e.date_entretien DESC LIMIT 1
) en ON TRUE;

-- 6. Indicateurs du tableau de bord, recalculés depuis les tables
CREATE OR REPLACE VIEW v_indicateurs_tableau_de_bord AS
SELECT (SELECT COUNT(*) FROM employe)                                      AS nb_employes,
       (SELECT COUNT(*) FROM candidature)                                  AS nb_candidatures,
       (SELECT COUNT(*) FROM permission WHERE statut = 'en attente')       AS nb_permissions_en_attente,
       (SELECT COALESCE(SUM(salaire_base), 0) FROM employe)                AS masse_salariale;

-- ---------------------------------------------------------------------
-- REQUÊTES DE TEST (chaque requête indique le résultat attendu)
-- ---------------------------------------------------------------------

-- T1. Offres ouvertes
SELECT * FROM v_offres_ouvertes ORDER BY date_limite;

-- T2. Masse salariale par service
SELECT * FROM v_masse_salariale_service ORDER BY masse_salariale DESC;

-- T3. Bulletins d'un mois donné (ici : la période la plus récente qui a des bulletins ; novembre 2026 avec les données de test)
SELECT *
FROM v_bulletins_detail
WHERE (annee, mois) = (SELECT p.annee, p.mois FROM periode_paie p
                         WHERE EXISTS (SELECT 1 FROM bulletin_paie b WHERE b.id_periode = p.id_periode)
                         ORDER BY p.annee DESC, p.mois DESC LIMIT 1)
ORDER BY employe;

-- T4. Permissions en attente
SELECT * FROM v_permissions_en_attente ORDER BY date_debut;

-- T5. Candidatures par offre et par statut
SELECT o.titre, c.statut, COUNT(*) AS nb
FROM candidature c JOIN offre_emploi o ON o.id_offre = c.id_offre
GROUP BY o.titre, c.statut
ORDER BY o.titre, c.statut;

-- T6. Service et chef de chaque service
SELECT s.nom AS service, e.nom || ' ' || e.prenom AS chef
FROM service s LEFT JOIN employe e ON e.id_employe = s.id_chef
ORDER BY s.nom;

-- T7. Droits d'accès par rôle
SELECT r.libelle AS role, COUNT(rd.id_droit) AS nb_droits
FROM role r LEFT JOIN role_droit_acces rd ON rd.id_role = r.id_role
GROUP BY r.libelle ORDER BY nb_droits DESC;

-- ---------------------------------------------------------------------
-- CONTRÔLES DE COHÉRENCE (chaque requête doit retourner 0 ligne)
-- ---------------------------------------------------------------------

-- C1. Bulletins dont le net ne respecte pas : brut + primes + heures sup - retenues - cotisations
SELECT id_bulletin FROM bulletin_paie
WHERE salaire_net <> salaire_brut + total_primes + montant_heures_sup - total_retenues - cotisations;

-- C2. Employés sans compte de connexion
SELECT id_employe, matricule FROM employe e
WHERE NOT EXISTS (SELECT 1 FROM compte c WHERE c.id_employe = e.id_employe);

-- C3. Chefs de service qui n'appartiennent pas à leur service
SELECT s.id_service FROM service s
JOIN employe e ON e.id_employe = s.id_chef
WHERE e.id_service IS DISTINCT FROM s.id_service;

-- C4. Entretiens planifiés pour une candidature déjà refusée
SELECT en.id_entretien FROM entretien en
JOIN candidature c ON c.id_candidature = en.id_candidature
WHERE en.statut = 'planifié' AND c.statut = 'refusée';
