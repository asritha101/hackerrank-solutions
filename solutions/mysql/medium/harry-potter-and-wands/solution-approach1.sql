-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/harry-potter-and-wands/problem?isFullScreen=true
-- Problem     Ollivander's Inventory
-- Difficulty  Medium
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:37 p.m.
-- Technique   correlated-subquery-filtering
-- Time        O(N^2)
-- Space       O(N)
-- Insight     The query identifies the minimum cost for each unique combination of power and age by using a correlated subquery to filter rows against the global minimum for that specific group.
-- Interview   Before: "How do I find the cheapest wand for every power and age group?" After: "I use a correlated subquery to match each wand's cost against the minimum cost for its specific power and age, resulting in O(N^2) complexity, which is acceptable given the constraints."
-- Pitfalls    (1) Failing to filter by is_evil = 0 in both the main query and the subquery.  (2) Incorrectly grouping by only one attribute instead of both power and age.  (3) Using an aggregate function without a proper correlated filter, which would return incorrect minimums for the specific power-age pairs.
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
