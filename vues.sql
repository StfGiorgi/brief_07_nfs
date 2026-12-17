-- Règle métier : un collège public hors éducation prioritaire est à regarder en priorité si son IPS est inférieur à 92.6 + 3, 
-- l'IPS du collège REP le plus favorisé.
-- Pourquoi une vue : elle évite de réécrire la jointure ips_colleges / etablissements, 
-- les filtres (public, hors éducation prioritaire) et le seuil dans chaque requête qui utilise cette liste.
DROP VIEW IF EXISTS colleges_hors_ep_sous_seuil;
CREATE VIEW colleges_hors_ep_sous_seuil AS
SELECT
    e.uai,
    e.nom_etablissement,
    e.code_commune,
    e.nom_commune,
    c.ips
FROM etablissements AS e
JOIN ips_colleges AS c ON e.uai = c.uai
WHERE c.secteur = 'public'
  AND e.education_prioritaire = 'hors éducation prioritaire'
  AND c.ips < 95.6
ORDER BY c.ips;