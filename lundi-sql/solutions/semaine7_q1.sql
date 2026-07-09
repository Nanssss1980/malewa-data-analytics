-- ============================================================
-- Malewa Data Analytics — Lundi SQL — Semaine 7
-- Niveau : intermédiaire+ | Concepts : LEFT JOIN, IS NULL
-- ============================================================
-- Question :
-- Trouve tous les clients qui n'ont JAMAIS passé de commande.
-- C'est une question marketing classique : qui sont les contacts
-- dans notre base qui ne sont pas encore convertis ?
-- ============================================================

SELECT
    c.client_id,
    c.client_name,
    c.client_type
FROM `spring-gift-489015-q2.malewa.clients` c
LEFT JOIN `spring-gift-489015-q2.malewa.orders` o
  ON c.client_id = o.client_id
WHERE o.client_id IS NULL
ORDER BY c.client_name;

-- ============================================================
-- Ce que tu aurais dû observer :
-- → Environ 30-35 clients sans aucune commande
-- → Ce sont des prospects potentiels pour Malewa !
-- → LEFT JOIN = garde TOUS les clients, même sans correspondance
-- → IS NULL = filtre ceux pour qui aucune commande n'existe
-- → C'est exactement le type d'analyse Growth/CRM qu'on fait en vrai
-- ============================================================
