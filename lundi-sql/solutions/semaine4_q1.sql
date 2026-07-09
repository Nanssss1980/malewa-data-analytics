-- ============================================================
-- Malewa Data Analytics — Lundi SQL — Semaine 4
-- Niveau : intermédiaire | Concepts : GROUP BY, SUM, AVG, ROUND
-- ============================================================
-- Question :
-- Calcule le chiffre d'affaires total (SUM) et le montant
-- moyen (AVG) par type d'événement, trié du CA le plus élevé
-- au plus faible.
-- ============================================================

SELECT
    event_type,
    ROUND(SUM(amount_chf), 2)  AS ca_total_chf,
    ROUND(AVG(amount_chf), 2)  AS montant_moyen_chf,
    COUNT(*)                    AS nb_commandes
FROM `spring-gift-489015-q2.malewa.orders`
GROUP BY event_type
ORDER BY ca_total_chf DESC;

-- ============================================================
-- Ce que tu aurais dû observer :
-- → Les mariages traditionnels génèrent le CA le plus élevé
--   malgré un nombre de commandes plus faible
-- → Les livraisons sont nombreuses mais avec un faible CA unitaire
-- → GROUP BY = regrouper les lignes par catégorie
-- → ROUND(..., 2) = arrondir à 2 décimales (bonne pratique CHF)
-- ============================================================
