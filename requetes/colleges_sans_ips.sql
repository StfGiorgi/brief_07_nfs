-- Responsable : Ny Hary
-- Objectif : trouver les collèges sans IPS
-- Tables :  etablissements , ips_colleges
-- Colonnes : nom_etablissement, statut, date_ouverture (créée à l'étape 7)
SELECT e.nom_etablissement, e.statut, e.date_ouverture
FROM etablissements as e
LEFT JOIN ips_colleges as c ON e.uai = c.uai
WHERE c.uai is NULL
AND e.type_etablissement = "Collège"
