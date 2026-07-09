-- ============================================================
-- Malewa Data Analytics — Lundi SQL — Semaine 5
-- Niveau : intermédiaire | Concepts : GROUP BY, EXTRACT(MONTH)
-- ============================================================
-- Question :
-- Affiche le nombre de commandes et le CA total par mois
-- (toutes années confondues), trié par mois croissant.
-- ============================================================

SELECT
    EXTRACT(MONTH FROM order_date) AS mois,
    COUNT(*)                        AS nb_commandes,
    ROUND(SUM(amount_chf), 2)       AS ca_total_chf
FROM `spring-gift-489015-q2.malewa.orders`
GROUP BY mois
ORDER BY mois ASC;

-- ============================================================
-- Ce que tu aurais dû observer :
-- → Pic clair en juin-août (festivals + mariages d'été)
-- → Deuxième pic en décembre (fêtes de fin d'année)
-- → Creux en janvier-février (basse saison)
-- → C'est la saisonnalité réelle de Malewa visible dans les données !
-- → EXTRACT(MONTH FROM date) = extraire le numéro du mois (1-12)
-- ============================================================
