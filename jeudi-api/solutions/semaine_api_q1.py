# ============================================================
# Malewa Data Analytics — Jeudi API — Semaine 1
# Niveau : débutant | Concepts : requests, .get(), .json()
# ============================================================
# Question :
# Appelle l'API publique restcountries pour la RDC et affiche
# le nom officiel, la capitale et la population.
# ============================================================

import requests

# URL de l'API publique (pas besoin de clé API)
url = "https://restcountries.com/v3.1/name/congo"

# Appel de l'API
response = requests.get(url)

# Vérifier que l'appel a réussi
print(f"Status code : {response.status_code}")  # 200 = succès

# Parser la réponse JSON
data = response.json()

# Filtrer pour trouver la RDC (Democratic Republic)
print("\n=== Pays trouvés ===")
for country in data:
    name = country.get('name', {}).get('common', '')
    official = country.get('name', {}).get('official', '')
    capital = country.get('capital', ['N/A'])[0]
    population = country.get('population', 0)

    print(f"\nNom commun   : {name}")
    print(f"Nom officiel : {official}")
    print(f"Capitale     : {capital}")
    print(f"Population   : {population:,}")

# ============================================================
# Ce que tu aurais dû observer :
# → Status code 200 = succès
# → Deux pays retournés : Congo et RDC
# → requests.get(url) = faire un appel HTTP GET
# → response.json() = convertir la réponse en dictionnaire Python
# → country['name']['official'] = naviguer dans un JSON imbriqué
# ============================================================
