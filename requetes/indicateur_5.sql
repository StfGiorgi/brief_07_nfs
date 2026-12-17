-- Controle de l'indice moyen pour le Rhône
SELECT
    ROUND(AVG(c.ips), 2) AS ips_moyen
FROM etablissements AS e
JOIN ips_colleges AS c ON e.uai = c.uai
WHERE c.secteur = 'public'
