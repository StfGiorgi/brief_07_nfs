# Installation
uv venv
uv pip install -r requirements.txt

# Sortie
## Première exécution du main
etablissements  1542
ips_colleges    173
ips_lycees      115
vues            0

## Sortie de la requete de contrôle suite au nettoyage
Sur les communes
nom_commune   nb
0                      Lyon  103
1              Villeurbanne  100
2                Vénissieux   62
3    Lyon 7e Arrondissement   53
4            Vaulx-en-Velin   47
Sur le statut
          statut    nb
0         public  1080
1          privé   422
2  non renseigné    40
Sur l'educ. prio
        education_prioritaire    nb
0  hors éducation prioritaire  1304
1                        REP+   123
2                         REP   115
Sur le type d'étab
           type_etablissement    nb
0                       École  1029
1                     Collège   231
2                       Lycée   155
3               Médico-social    57
4       Service Administratif    40
5               non renseigné    13
6                       Autre     9
7  Information et orientation     7
8                        EREA     1
## Etape de nettoyage
Modification de "import.py" avec creation d'une fonction de nettoyage des ETS

# SQL
## Requête de controle de cle
uv run python lancer.py requetes/controle_cle.sql
uv run python lancer.py requetes/controle_college.sql
