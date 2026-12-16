-- Requete de recherche du seuil
-- SELECT education_prioritaire, round(AVG(ips), 1) as IPS_Moyen, count(*) as nb,
-- MIN(ips) as ips_min, MAX(ips) as ips_max
-- FROM etablissements as e
-- INNER JOIN ips_colleges as c ON e.uai = c.uai
-- WHERE c.secteur = 'public'
-- GROUP BY education_prioritaire
-- ORDER BY nb ASC

-- Collèges publics hors éducation prioritaire dont l'IPS est inférieur à 92.6
-- (92.6 = IPS du collège REP le plus favorisé, voir requetes/seuil.sql)
-- SELECT
--     e.uai,
--     e.nom_etablissement,
--     e.nom_commune,
--     c.ips
-- FROM etablissements AS e
-- JOIN ips_colleges AS c ON e.uai = c.uai
-- WHERE c.secteur = 'public'
--   AND e.education_prioritaire = 'hors éducation prioritaire'
--   AND c.ips < 92.6
-- ORDER BY c.ips;

SELECT * FROM colleges_hors_ep_sous_seuil ORDER BY ips;
