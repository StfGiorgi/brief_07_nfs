-- Requete de recherche du seuil
-- Mise en avant du 92.6
SELECT education_prioritaire, round(AVG(ips), 1) as IPS_Moyen, count(*) as nb,
MIN(ips) as ips_min, MAX(ips) as ips_max
FROM etablissements as e
INNER JOIN ips_colleges as c ON e.uai = c.uai
WHERE c.secteur = 'public'
GROUP BY education_prioritaire
ORDER BY nb ASC