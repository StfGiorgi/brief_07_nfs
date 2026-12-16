-- Les tables qui ont une clé étrangère sont supprimées en premier
DROP TABLE IF EXISTS etablissements_prioritaires;
DROP TABLE IF EXISTS ips_colleges;
DROP TABLE IF EXISTS ips_lycees;
DROP TABLE IF EXISTS etablissements;

CREATE TABLE etablissements (
    uai TEXT PRIMARY KEY,
    nom_etablissement TEXT,
    type_etablissement TEXT,
    statut_public_prive TEXT,
    statut TEXT,
    code_commune TEXT,
    nom_commune TEXT,
    appartenance_education_prioritaire TEXT,
    education_prioritaire TEXT,
    date_ouverture TEXT
);

ALTER TABLE etablissements DROP COLUMN appartenance_education_prioritaire;
ALTER TABLE etablissements DROP COLUMN statut_public_prive;

CREATE TABLE ips_colleges (
    uai TEXT PRIMARY KEY REFERENCES etablissements (uai),
    nom_de_l_etablissement TEXT,
    secteur TEXT,
    ips REAL,
    ecart_type_de_l_ips REAL,
    ips_national REAL
);

CREATE TABLE ips_lycees (
    uai TEXT PRIMARY KEY REFERENCES etablissements (uai),
    nom_de_l_etablissement TEXT,
    secteur TEXT,
    type_de_lycee TEXT,
    ips_etab REAL,
    ips_national_legt REAL,
    ips_national_lpo REAL,
    ips_national_lp REAL
);

CREATE TABLE etablissements_prioritaires (
    uai TEXT PRIMARY KEY REFERENCES etablissements (uai),
    label TEXT
);