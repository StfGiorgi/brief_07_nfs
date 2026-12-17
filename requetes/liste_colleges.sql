-- liste_colleges.sql
-- Objectif : Garder les collèges hors éducation prioritaire dont l'IPS est sous le seuil de 92,6 dans le périmètre choisi.
-- Tables : etablissements , ips_collège
-- Colonnes : e.uai , e.nom_etablissement , e.nom_commune , c.ips
-- Collèges publics hors éducation prioritaire dont l'IPS est inférieur à 92.6
-- SELECT e.uai , e.nom_etablissement , e.nom_commune , c.ips
-- FROM etablissements AS e
-- JOIN ips_colleges AS c ON e.uai = c.uai
-- WHERE c.secteur = 'public' AND e.education_prioritaire = 'hors éducation prioritaire' AND c.ips <= 92.6
-- ORDER BY c.ips

SELECT * FROM colleges_hors_ep_sous_seuil ORDER BY ips;