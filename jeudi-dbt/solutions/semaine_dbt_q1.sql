-- ============================================================
-- Malewa Data Analytics — Jeudi dbt — Semaine 1
-- Niveau : débutant | Concepts : modèle staging, source, renommage
-- ============================================================
-- Question :
-- Crée un modèle dbt stg_malewa_orders qui charge la table brute
-- orders depuis BigQuery et renomme amount_chf en revenue_chf.
-- ============================================================
-- Fichier à créer : models/staging/stg_malewa_orders.sql
-- ============================================================

SELECT
    order_id,
    order_date,
    event_type,
    event_name,
    region,
    city,
    n_guests,
    amount_chf AS revenue_chf,   -- renommage ici
    client_id
FROM {{ source('malewa', 'orders') }}

-- ============================================================
-- Ce que tu aurais dû faire :
-- 1. Créer le fichier models/staging/stg_malewa_orders.sql
-- 2. Définir la source dans sources.yml :
--    - name: malewa
--      tables:
--        - name: orders
-- 3. Lancer : dbt run --select stg_malewa_orders
-- 4. Vérifier dans BigQuery que la table apparaît avec revenue_chf
--
-- Concepts clés :
-- → {{ source() }} = référencer une table brute externe (BigQuery)
-- → AS revenue_chf = renommer une colonne
-- → Les modèles staging = couche de nettoyage/renommage
-- ============================================================
