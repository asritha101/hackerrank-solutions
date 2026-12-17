-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/print-prime-numbers/problem?isFullScreen=true
-- Problem     Print Prime Numbers
-- Difficulty  Medium
-- Subdomain   Alternative Queries
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 03:33 p.m.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/

WITH RECURSIVE Numbers AS (
    SELECT 2 AS n

    UNION ALL

    SELECT n + 1
    FROM Numbers
    WHERE n < 1000
)
SELECT GROUP_CONCAT(n ORDER BY n SEPARATOR '&')
FROM Numbers
WHERE NOT EXISTS (
    SELECT 1
    FROM Numbers AS N2
    WHERE N2.n < Numbers.n
      AND N2.n <= SQRT(Numbers.n)
      AND Numbers.n % N2.n = 0
);
