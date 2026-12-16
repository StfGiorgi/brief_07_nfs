-- Controle de cle des etablissements
SELECT uai, COUNT(*) AS nb
FROM ips_colleges
GROUP BY uai
HAVING COUNT(*) > 1;