--IPS moyen des collèges publics selon l'éducation prioritaire
SELECT education_prioritaire, round(AVG(ips), 1) as IPS_Moyen, count(*) as nb
FROM etablissements as e
INNER JOIN ips_colleges as c ON e.uai = c.uai
WHERE c.secteur = 'public'
GROUP BY education_prioritaire
ORDER BY nb ASC