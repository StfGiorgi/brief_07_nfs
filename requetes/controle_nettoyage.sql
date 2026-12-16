-- Controle de la fonctoin de nettoyage de importer apres relance du main
SELECT type_etablissement, COUNT(*) AS nb
FROM etablissements
GROUP BY type_etablissement
ORDER BY nb DESC;
