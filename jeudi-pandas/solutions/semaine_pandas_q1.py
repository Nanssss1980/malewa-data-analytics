# ============================================================
# Malewa Data Analytics — Jeudi Pandas — Semaine 1
# Niveau : débutant | Concepts : read_csv, head, columns
# ============================================================
# Question :
# Charge le fichier data/malewa_orders.csv dans un DataFrame
# Pandas. Affiche les 5 premières lignes et la liste des colonnes.
# ============================================================

import pandas as pd

# Charger le CSV
df = pd.read_csv('data/malewa_orders.csv')

# Afficher les 5 premières lignes
print("=== 5 premières lignes ===")
print(df.head())

# Afficher les colonnes
print("\n=== Colonnes disponibles ===")
print(df.columns.tolist())

# Bonus : infos générales sur le dataset
print("\n=== Infos générales ===")
print(df.info())

# ============================================================
# Ce que tu aurais dû observer :
# → 180 lignes, 9 colonnes
# → order_date est en format string (pas encore datetime)
# → event_name a des valeurs vides pour les non-festivals
# → df.head() = 5 premières lignes par défaut
# → df.columns = liste des noms de colonnes
# ============================================================
