-- ============================================================
-- Malewa Data Analytics — Lundi SQL — Semaine 3
-- Niveau : débutant | Concepts : COUNT, EXTRACT, filtrer par année
-- ============================================================
-- Question :
-- Compte le nombre total de commandes passées en 2025.
-- ============================================================

SELECT COUNT(*) AS total_commandes_2025
FROM `spring-gift-489015-q2.malewa.orders`
WHERE EXTRACT(YEAR FROM order_date) = 2025;

-- ============================================================
-- Ce que tu aurais dû observer :
-- → Environ 95 commandes en 2025 (légère croissance vs 2024)
-- → EXTRACT(YEAR FROM date) = extraire l'année d'une date
-- → COUNT(*) = compter toutes les lignes qui passent le filtre
-- → AS total_commandes_2025 = donner un nom lisible à la colonne
-- ============================================================
