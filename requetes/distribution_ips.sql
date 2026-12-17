-- Distribution : IPS de chaque collège public, avec son éducation prioritaire
-- Attendu : 116 lignes (16 REP+, 17 REP, 83 hors éducation prioritaire)
SELECT e.education_prioritaire, c.ips
FROM etablissements AS e
JOIN ips_colleges AS c ON e.uai = c.uai
WHERE c.secteur = 'public';