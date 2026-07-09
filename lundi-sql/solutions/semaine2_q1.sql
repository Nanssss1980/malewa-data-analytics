-- ============================================================
-- Malewa Data Analytics — Lundi SQL — Semaine 2
-- Niveau : débutant | Concepts : SELECT colonnes, WHERE, ORDER BY, LIMIT
-- ============================================================
-- Question :
-- Affiche les 10 commandes de type Livraison avec le montant
-- le plus bas. Montre uniquement : order_id, order_date,
-- city, amount_chf.
-- ============================================================

SELECT order_id, order_date, city, amount_chf
FROM `spring-gift-489015-q2.malewa.orders`
WHERE event_type = 'Livraison'
ORDER BY amount_chf ASC
LIMIT 10;

-- ============================================================
-- Ce que tu aurais dû observer :
-- → Les livraisons les moins chères sont souvent < 100 CHF
-- → Elles sont réparties entre Vaud et Genève
-- → ASC = du plus petit au plus grand (opposé de DESC)
-- → SELECT colonnes précises = bonne pratique (évite SELECT *)
-- ============================================================
