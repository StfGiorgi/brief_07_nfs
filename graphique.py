import sqlite3

import matplotlib.pyplot as plt
import pandas as pd

SEUIL = 92.6  # IPS du collège REP le plus favorisé (requetes/liste_collges.sql)
IPS_NATIONAL = 106.1  # IPS national des collèges (colonne ips_national)

# 1. Lire les données : une ligne par collège public
con = sqlite3.connect("etablissements.db")
with open("requetes/distribution_ips.sql", encoding="utf-8") as f:
    resultat = pd.read_sql(f.read(), con)
con.close()
print(resultat)

# 2. Donner une position verticale à chaque groupe (0, 1, 2)
groupes = ["REP+", "REP", "hors éducation prioritaire"]
position = resultat["education_prioritaire"].map({g: i for i, g in enumerate(groupes)})

# Petit décalage vertical pour que les points ne se cachent pas :
# dans chaque groupe, les collèges sont numérotés 0, 1, 2, 3...
# et on les répartit sur 5 hauteurs qui se répètent (-0.2, -0.1, 0, 0.1, 0.2)
numero = resultat.groupby("education_prioritaire").cumcount()
y = position + (numero % 5 - 2) * 0.1

# 3. Séparer les collèges à signaler : hors éducation prioritaire et sous le seuil
a_signaler = (resultat["education_prioritaire"] == "hors éducation prioritaire") & (
    resultat["ips"] < SEUIL
)

# 4. Tracer
fig, ax = plt.subplots(figsize=(9, 4.5))
ax.scatter(
    resultat["ips"][~a_signaler], y[~a_signaler], color="#9aa7b4", s=25, label="Collège"
)
ax.scatter(
    resultat["ips"][a_signaler],
    y[a_signaler],
    color="#c0392b",
    marker="D",
    s=40,
    label=f"Hors éducation prioritaire, IPS < {SEUIL}",
)

# Lignes de repère
ax.axvline(
    SEUIL,
    color="#c0392b",
    linestyle="--",
    linewidth=1,
    label=f"Seuil : {SEUIL} (IPS max des REP)",
)
ax.axvline(
    IPS_NATIONAL,
    color="black",
    linestyle=":",
    linewidth=1,
    label=f"IPS national : {IPS_NATIONAL}",
)

# 5. Titre, axes, légende
ax.set_yticks(range(len(groupes)), groupes)
ax.set_title("IPS des collèges publics du Rhône")
ax.set_xlabel("IPS du collège")
ax.set_ylabel("Typologie d'éducation")
ax.spines[["top", "right"]].set_visible(False)
ax.legend(loc="lower right", fontsize=8)
plt.tight_layout()

plt.savefig("figures/graphique.png", dpi=150)
plt.show()
