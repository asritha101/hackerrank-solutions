-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/harry-potter-and-wands/problem?isFullScreen=true
-- Problem     Ollivander's Inventory
-- Difficulty  Medium
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:37 p.m.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT
    W.id,
    WP.age,
    W.coins_needed,
    W.power
FROM Wands W
JOIN Wands_Property WP
    ON W.code = WP.code
WHERE WP.is_evil = 0
AND W.coins_needed = (
    SELECT MIN(W2.coins_needed)
    FROM Wands W2
    JOIN Wands_Property WP2
        ON W2.code = WP2.code
    WHERE W2.power = W.power
      AND WP2.age = WP.age
      AND WP2.is_evil = 0
)
ORDER BY
    W.power DESC,
    WP.age DESC;
