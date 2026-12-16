-- Controle de cle des etablissements
SELECT uai, COUNT(*) AS nb
FROM etablissements_prioritaires
GROUP BY uai;
-- HAVING COUNT(*) > 1;

-- # Controle de cle de annuaire
-- SELECT COUNT(*) AS total_lignes,
--        COUNT(DISTINCT identifiant_de_l_etablissement) AS id_uniques,
--        SUM(CASE WHEN identifiant_de_l_etablissement IS NULL OR identifiant_de_l_etablissement = '' THEN 1 ELSE 0 END) AS id_nuls
-- FROM annuaire;

-- # Controle des doublons
-- SELECT identifiant_de_l_etablissement, COUNT(*) AS nb
-- FROM annuaire
-- GROUP BY identifiant_de_l_etablissement
-- HAVING COUNT(*) > 1
-- ORDER BY nb DESC;

