-- Responsable : Stf
-- Controle de la jointure des fichiers d'IPS et d'établissement
-- Tables : ips_colleges (une ligne par collège), etablissements (une ligne par UAI)
-- Colonnes : uai
SELECT COUNT(*) AS nb
FROM ips_colleges AS i
JOIN etablissements AS e ON e.uai = i.uai;