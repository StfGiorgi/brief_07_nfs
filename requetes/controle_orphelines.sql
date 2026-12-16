-- Controle cle orphelines etablissements
SELECT p.uai, p.label
FROM etablissements_prioritaires AS p
LEFT JOIN etablissements AS e ON p.uai = e.uai
WHERE e.uai IS NULL;

