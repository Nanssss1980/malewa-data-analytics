# Malewa Data Analytics — Jeudi Google Sheets — Semaine 1
**Niveau : débutant | Concepts : import CSV, tableau croisé dynamique**

## Question
Importe le CSV Malewa dans Google Sheets. Crée un tableau croisé dynamique
qui montre le CA total par `event_type` et par `region`.

---

## Solution étape par étape

### 1. Importer le CSV
1. Ouvre un nouveau Google Sheet
2. **Fichier → Importer → Importer un fichier**
3. Sélectionne `malewa_orders.csv`
4. Séparateur : **virgule**
5. Clique **Importer les données**

### 2. Créer le tableau croisé dynamique
1. Sélectionne toutes les données (`Cmd+A`)
2. **Insertion → Tableau croisé dynamique**
3. Choisis **Nouvelle feuille** → OK

### 3. Configurer le tableau
Dans le panneau à droite :
- **Lignes** → Ajouter : `event_type`
- **Colonnes** → Ajouter : `region`
- **Valeurs** → Ajouter : `amount_chf` → résumer par **SOMME**

### 4. Résultat attendu

|  | Genève | Vaud | Total |
|---|---|---|---|
| Événement privé | ~X CHF | ~X CHF | ~X CHF |
| Festival | ~X CHF | ~X CHF | ~X CHF |
| Livraison | ~X CHF | ~X CHF | ~X CHF |
| Mariage traditionnel | ~X CHF | ~X CHF | ~X CHF |

---

## Ce que tu aurais dû observer
- Les mariages traditionnels génèrent le CA le plus élevé
- Vaud représente ~55-60% du CA total (Malewa basé à Lausanne)
- Les tableaux croisés dynamiques permettent de croiser deux dimensions sans écrire de code
- C'est l'équivalent visuel d'un `GROUP BY event_type, region` en SQL
