import pandas as pd

FICHIERS = {
    "ips_colleges": "data/ips-colleges-rhone.csv",
    "ips_lycees": "data/ips-lycees-rhone.csv",
}


def nettoyage(annuaire):
    """fonction de nettoyage de la table etablissement.
    remplace les cellules vides par les bonnes valeurs
    corrige les ecritures de certaines valeurs et remplace 2 colonnes
    """
    annuaire["education_prioritaire"] = annuaire[
        "appartenance_education_prioritaire"
    ].fillna("hors éducation prioritaire")

    annuaire["statut"] = (
        annuaire["statut_public_prive"].str.lower().fillna("non renseigné")
    )

    annuaire["type_etablissement"] = (
        annuaire["type_etablissement"]
        .fillna("non renseigné")
        .str.replace("Ecole", "École")
    )

    # ligne qui supprime les deux espaces dans les noms de communes
    # r"\s+" : Le motif recherché, écrit sous forme d'expression régulière
    # regex=True : Indique à Pandas d'interpréter le premier argument (r"\s+")
    # comme une expression régulière et non comme du texte littéral (sinon il chercherait littéralement les caractères)
    annuaire["nom_commune"] = (
        annuaire["nom_commune"]
        .str.replace("Ecully", "Écully")
        .str.replace(r"\s+", " ", regex=True)
        .str.strip()
    )
    annuaire = annuaire.drop(
        columns=["appartenance_education_prioritaire", "statut_public_prive"]
    )
    return annuaire


def creat_etab_prio(etab_prio):
    """Création de la table des établissements prioritaires.
    Qui répondent à REP ou REP+ en label
    """
    etab_prio = etab_prio[
        (etab_prio["education_prioritaire"] == "REP")
        | (etab_prio["education_prioritaire"] == "REP+")
    ]
    etab_prio = etab_prio[["uai", "education_prioritaire"]].rename(
        columns={"education_prioritaire": "label"}
    )
    return etab_prio


def remplir(tableau, nom, con):
    # Garder les colonnes écrites dans schema.sql
    colonnes = [ligne[1] for ligne in con.execute(f"PRAGMA table_info({nom})")]
    nb = tableau[colonnes].to_sql(nom, con, index=False, if_exists="append")
    print(nom, nb)


def importer(con):
    # Les codes restent du texte
    annuaire = pd.read_csv(
        "data/annuaire-rhone.csv", dtype={"code_postal": str, "code_commune": str}
    )
    annuaire = annuaire.rename(columns={"identifiant_de_l_etablissement": "uai"})
    # Une ligne par UAI : on garde la première ligne de chaque établissement
    etablissements = annuaire.drop_duplicates("uai")
    etablissements = nettoyage(etablissements)
    remplir(etablissements, "etablissements", con)

    # permet l'appel de la fonction de formatage du df puis l'appel au remplissage de la table avec ce df
    etab_prio = creat_etab_prio(etablissements)
    remplir(etab_prio, "etablissements_prioritaires", con)

    # permet le remplissage des tables avec les fichiers donnés en début de code
    for nom, fichier in FICHIERS.items():
        table = pd.read_csv(fichier, dtype={"code_insee_de_la_commune": str})
        remplir(table, nom, con)

    print(len(annuaire) - len(etablissements))
