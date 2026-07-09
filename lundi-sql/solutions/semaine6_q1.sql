-- ============================================================
-- Malewa Data Analytics — Lundi SQL — Semaine 6
-- Niveau : intermédiaire+ | Concepts : JOIN entre deux tables
-- ============================================================
-- Question :
-- Affiche les 10 commandes les plus chères avec le nom du client
-- (pas juste son ID). Montre : order_id, order_date, event_type,
-- amount_chf, client_name, client_type.
-- ============================================================

SELECT
    o.order_id,
    o.order_date,
    o.event_type,
    o.amount_chf,
    c.client_name,
    c.client_type
FROM `spring-gift-489015-q2.malewa.orders` o
JOIN `spring-gift-489015-q2.malewa.clients` c
  ON o.client_id = c.client_id
ORDER BY o.amount_chf DESC
LIMIT 10;

-- ============================================================
-- Ce que tu aurais dû observer :
-- → Les mariages traditionnels dominent le top 10
-- → On voit maintenant les vrais noms (Mukendi, Kabongo, etc.)
-- → JOIN = relier deux tables via une colonne commune (client_id)
-- → o. et c. = alias pour éviter l'ambiguïté entre les tables
-- ============================================================
