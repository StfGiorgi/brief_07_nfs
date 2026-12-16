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

