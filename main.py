import sqlite3

from importer import importer

BASE = "etablissements.db"


def main():
    con = sqlite3.connect(BASE)
    con.execute("PRAGMA foreign_keys = ON")
    with open("schema.sql", encoding="utf-8") as f:
        con.executescript(f.read())
    importer(con)
    with open("vues.sql", encoding="utf-8") as f:
        con.executescript(f.read())
    nb = con.execute(
        "SELECT COUNT(*) FROM sqlite_master WHERE type = 'view'"
    ).fetchone()[0]
    print("vues", nb)
    con.close()


if __name__ == "__main__":
    main()
