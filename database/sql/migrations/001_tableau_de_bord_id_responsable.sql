-- À exécuter UNE SEULE FOIS dans pgAdmin (base rh_management)
BEGIN;
ALTER TABLE tableau_de_bord
  ADD COLUMN id_responsable INTEGER REFERENCES responsable_rh(id_employe);
-- rattache le tableau de bord existant au responsable RH n° 1
UPDATE tableau_de_bord SET id_responsable = 1 WHERE id_responsable IS NULL;
ALTER TABLE tableau_de_bord ALTER COLUMN id_responsable SET NOT NULL;
COMMIT;
