# Identification des collèges hors éducation prioritaire présentant un IPS faible

## 1. Contexte
L’étude vise à repérer, dans le département du Rhône, les collèges publics et privés situés hors éducation prioritaire (hors REP et REP+) dont le profil social des élèves présente un niveau social comparable à celui observé dans certains établissements de l’éducation prioritaire.

L’objectif est de faire ressortir les collèges publics et privés qui, au regard de leur IPS, seraient susceptibles d'appartenir aux réseaux d'éducation prioritaire REP/REP+.

## 2. Méthode
L’Indice de Position Sociale (IPS) permet d’appréhender le profil social des élèves à partir des catégories socioprofessionnelles de leurs parents. Plus l’IPS est faible, plus le profil social des élèves est considéré comme défavorisé.
Le seuil part de 92,6, l'IPS du collège REP le plus favorisé : un collège hors éducation prioritaire sous cette valeur accueille un public plus défavorisé qu'au moins un collège REP. Une marge de 3 points en tant qu'incertitude absolue porte le seuil à 95,6

* **Seuil de référence :** fixé à **95,6 points** (à partir de la valeur initiale de 92,6 à laquelle a été ajoutée une incertitude absolue de 3 points).
* **Indicateur calculé :** nombre de collèges publics et privés hors REP et REP+ dont l’IPS est inférieur ou égal au seuil de 95,6.

## 3. Données mobilisées
L’analyse s’appuie sur les données de la rentrée scolaire 2024-2025 :

* **Annuaire des établissements (`annuaire-rhone.csv`) :** identification des collèges et appartenance à l’éducation prioritaire.
* **IPS des collèges (`ips-colleges-rhone.csv`) :** indice de position sociale des élèves et informations associées pour la rentrée 2024-2025.
* **IPS des lycées (`ips-lycees-rhone.csv`) :** données relatives aux lycées à la rentrée 2024-2025, utilisées pour l'import et non pour répondre directement à la question.

> **Sources :** données publiques du ministère de l’Éducation nationale, diffusées sur la plateforme [data.education.gouv.fr](https://education.gouv.fr) (Licence Ouverte Etalab 2.0).

## 4. Qualité des données
Un travail de nettoyage et d’harmonisation a été réalisé sur la table `etablissements` afin de fiabiliser les informations et de faciliter leur exploitation :

* **Éducation prioritaire :** création d’une colonne `education_prioritaire` sans valeur vide, avec 1 304 établissements hors éducation prioritaire, 123 en REP+ et 115 en REP.
* **Statut des établissements :** création d’une colonne `statut` à partir de `statut_public_prive`, avec harmonisation en minuscules et remplacement des valeurs vides par « non renseigné ». La répartition obtenue est de 1 080 établissements publics, 422 privés et 40 non renseignés.
* **Type d’établissement :** harmonisation de la valeur « Ecole » en « École » et remplacement des valeurs vides par « non renseigné ». Le contrôle fait apparaître 1 029 établissements de type « École » et 13 sans type renseigné.
* **Noms des communes :** correction de « Ecully » en « Écully » et suppression des espaces multiples entre les mots. Cette harmonisation permet de passer de 270 à 269 noms de communes distincts, avec 16 occurrences d’« Écully ».

Ces traitements permettent d’obtenir des données plus homogènes, de limiter les différences liées aux variations d’écriture et de disposer de catégories complètes pour les analyses statistiques et les requêtes SQL.

## 5. Constats
* **Éducation prioritaire :** 16 collèges publics REP+ / 17 collèges publics REP.
* **Hors éducation prioritaire :** 83 collèges publics.
* **Seuil de comparaison :** IPS = 95,6.

## 6. Résultats
L’application du seuil de 95,6 points fait ressortir **11 collèges** publics et privés hors REP et REP+ :
* **6 établissements** présentent un IPS inférieur ou égal à 92,6.
* **6 établissements** supplémentaires se situent entre 92,6 et 95,6.
* Les IPS des 12 établissements s’échelonnent de **79,6 à 94,7 points**.

| UAI | Établissement | Commune | IPS |
| :--- | :--- | :--- | :--- |
| 0692583H | Collège Paul Vallon | Givors | 79,6 |
| 0692520P | Collège Frédéric Mistral | Feyzin | 89,0 |
| 0692417C | Collège Boris Vian | Saint-Priest | 89,2 |
| 0692160Y | Collège Gérard Philipe | Saint-Priest | 90,3 |
| 0692164C | Collège La Platière | Thizy-les-Bourgs | 90,5 |
| 0694406P | Collège Simone Veil | Saint-Priest | 92,1 |
| 0691798E | Collège les Battières | Lyon | 93,3 |
| 0691478G | Collège Jean Macé | Villeurbanne | 93,3 |
| 0691481K | Collège Laurent Mourguet | Écully | 93,3 |
| 0691675W | Collège Louis Jouvet | Villeurbanne | 94,5 |
| 0692420F | Collège Maurice Utrillo | Limas | 94,7 |

A noter nous avons identifié un collège privé sous le seuil :
| UAI | Établissement | Commune | IPS |
| :--- | :--- | :--- | :--- |
| 0690590S | Collège Sainte-Marie | Cours | 94,3 |

### Graphiques
![Les collèges classés par type d'éducation et IPS](../figures/graphique.png)

## 7. Conclusion
L’analyse identifie 11 collèges hors REP et REP+ dont l’IPS est inférieur ou égal au seuil IPS déterminé à 95,6.

Ce résultat montre que certains collèges non classés en éducation prioritaire peuvent présenter un IPS faible, parfois inférieur à celui d’établissements classés en REP ou REP+.

Ce résultat met ainsi en évidence un possible décalage entre l’indicateur social mesuré et le classement administratif. Il ne permet pas, à lui seul, de conclure à l’éligibilité de ces établissements aux réseaux REP/REP+.
