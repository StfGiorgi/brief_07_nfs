# Installation
uv venv
uv pip install -r requirements.txt

# Tables
etablissements                  -> liste des etablissements du Rhône
ips_colleges                    -> liste l'IPS de chaque collège
ips_lycees                      -> liste l'IPS de chaque lycees
etablissements_prioritaires     -> contient l'UAI et le LABEL (REP ou REP+ uniquement) de chaque établissement

# Sortie
## Première exécution du main.py
etablissements  1542
ips_colleges    173
ips_lycees      115
vues            0

## Sortie de la requete de contrôle suite au nettoyage
Execution des requetes de contrôle à chaque nettoyage

## Etape de nettoyage
Modification de "importer.py" avec creation d'une fonction de nettoyage des ETS
Creation de la table "etablissements_prioritaires" pour ne garder que les REP ou REP+ avec leur code UAI

# SQL
## Requête de controle de cle
uv run python lancer.py requetes/controle_cle.sql
uv run python lancer.py requetes/controle_college.sql

## Requète des indicateurs
Indicateur 1 :
--IPS moyen des collèges publics selon l'éducation prioritaire
| Éducation prioritaire | IPS Moyen | Nombre (nb) |
| :--- | :---: | :---: |
| REP+ | 76.3 | 16 |
| REP | 83.9 | 17 |
| Hors éducation prioritaire | 109.8 | 83 |

Indicateur 2 :
-- Part des collèges hors EP sous l'IPS national
| Nombre de collèges | Sous l'IPS national | Part (%) |
| :---: | :---: | :---: |
| 83 | 36 | 43.4 % |

Indicateur 3 :
Les indicateurs 1 et 2 ont montré qu'en moyenne, les collèges hors éducation prioritaire vont bien (IPS moyen de 109.8). Pourtant, 43 % d'entre eux sont sous l'IPS national. L'indicateur 3 cherche où ils se trouvent. Si plusieurs collèges défavorisés sont regroupés dans une même commune, c'est un signal pour le commanditaire : ces communes accueillent un public proche de l'éducation prioritaire, sans en avoir le label ni les moyens.

| Code commune | Commune | Nombre de collèges | Sous l'IPS national | Part (%) |
| :---: | :--- | :---: | :---: | :---: |
| 69266 | Villeurbanne | 4 | 4 | 100.0 % |
| 69290 | Saint-Priest | 3 | 3 | 100.0 % |
| 69282 | Meyzieu | 3 | 2 | 66.7 % |
| 69385 | Lyon (5e arr.) | 3 | 2 | 66.7 % |
| 69383 | Lyon (3e arr.) | 5 | 3 | 60.0 % |
| 69034 | Caluire-et-Cuire | 3 | 1 | 33.3 % |
| 69387 | Lyon (7e arr.) | 3 | 1 | 33.3 % |

Indicateur 4 :
Permet de confirmer le seuil de 92.6% auquel nous ajouterons +3 en INCERTITUDE ABSOLUE

| education_prioritaire | IPS_Moyen | nb | ips_min | ips_max |
| :--- | :---: | :---: | :---: | :---: |
| REP+ | 76.3 | 16 | 69.1 | 85.2 |
| REP | 83.9 | 17 | 77.8 | 92.6 |
| hors éducation prioritaire | 109.8 | 83 | 79.6 | 147.6 |

Indicateur 5 :
Contrôle de l'IPS moyen du Rhône pour vérifier s'il y a une piste supplémentaire de seuil

ips_moyen
101.42

Liste collèges :
Utilisation du seuil de 92.6 + 3 en INCERTITUDE ABSOLUE pour vérifier la liste des collèges à donner au commanditaire

| uai | nom_etablissement | nom_commune | ips |
| :--- | :--- | :--- | :---: |
| 0692583H | Collège Paul Vallon | Givors | 79.6 |
| 0692520P | Collège Frédéric Mistral | Feyzin | 89.0 |
| 0692417C | Collège Boris Vian | Saint-Priest | 89.2 |
| 0692160Y | Collège Gérard Philipe | Saint-Priest | 90.3 |
| 0692164C | Collège La Platière | Thizy-les-Bourgs | 90.5 |
| 0694406P | Collège Simone Veil | Saint-Priest | 92.1 |

## Vues
-- Règle métier : un collège public hors éducation prioritaire est à regarder en priorité si son IPS est inférieur à 92.6 + 3, 
-- l'IPS du collège REP le plus favorisé.
-- Pourquoi une vue : elle évite de réécrire la jointure ips_colleges / etablissements, 
-- les filtres (public, hors éducation prioritaire) et le seuil dans chaque requête qui utilise cette liste.

## Graphique
![Les collèges classés par type d'éducation et IPS](figures/graphique.png)

## Conclusion
Six collèges publics hors éducation prioritaire ont un IPS inférieur à celui du collège REP le plus favorisé (92.6 + 3) : leur public est comparable à celui de l'éducation prioritaire, sans en avoir le label.