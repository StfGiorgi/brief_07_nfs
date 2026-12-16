-- Controle cle orphelines etablissements
SELECT e.uai, e.nom_de_l_etablissement, e.nom_de_la_commune
FROM etablissements e
LEFT JOIN annuaire a ON e.uai = a.identifiant_de_l_etablissement
WHERE a.identifiant_de_l_etablissement IS NULL;

