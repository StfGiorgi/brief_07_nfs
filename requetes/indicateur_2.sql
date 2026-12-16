-- Part des collèges hors EP sous l'IPS national
SELECT count(*) as nb_colleges,
SUM(c.ips < c.ips_national) as nb_sous_ips_national,
ROUND(AVG(c.ips < c.ips_national) * 100, 1) AS part_pct
FROM etablissements as e
INNER JOIN ips_colleges as c ON e.uai = c.uai
WHERE e.statut = "public" AND e.education_prioritaire = "hors éducation prioritaire"