import sqlite3
import sys

import pandas as pd

con = sqlite3.connect("etablissements.db")
with open(sys.argv[1], encoding="utf-8") as f:
    requete = f.read()

print(pd.read_sql(requete, con))
con.close()
