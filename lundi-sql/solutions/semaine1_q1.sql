-- ============================================================
-- Malewa Data Analytics — Lundi SQL — Semaine 1
-- Niveau : débutant | Concepts : SELECT, WHERE, ORDER BY
-- ============================================================
-- Question :
-- Affiche toutes les commandes de la région Genève
-- dont le montant dépasse 1 000 CHF,
-- triées du montant le plus élevé au plus faible.
-- ============================================================

SELECT *
FROM `spring-gift-489015-q2.malewa.orders`
WHERE region = 'Genève'
  AND amount_chf > 1000
ORDER BY amount_chf DESC;

-- ============================================================
-- Ce que tu aurais dû observer :
-- → Environ 20-25 commandes selon le dataset
-- → Les mariages traditionnels dominent les montants élevés
-- → ORDER BY DESC = du plus grand au plus petit
-- ============================================================
