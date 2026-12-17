-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/draw-the-triangle-2/problem?isFullScreen=true
-- Problem     Draw The Triangle 2
-- Difficulty  Easy
-- Subdomain   Alternative Queries
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 03:30 p.m.
-- Technique   recursive-cte-string-repeat
-- Time        O(N^2)
-- Space       O(N)
-- Insight     The recursive common table expression generates a sequence of integers from 1 to 20, which the REPEAT function uses to construct rows of increasing asterisk counts.
-- Interview   Before: "How would you generate a pattern of increasing characters without a loop?" After: "I used a recursive CTE to generate row indices, then applied the REPEAT function. This approach runs in O(N^2) time complexity, where N is 20, effectively building the triangle row by row."
-- Pitfalls    (1) Failing to set the termination condition in the WHERE clause leads to an infinite recursion error.  (2) Using REPEAT('*', n) instead of REPEAT('* ', n) results in a missing space between asterisks, violating the pattern format.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
WITH RECURSIVE pattern AS (
    SELECT 1 AS n

    UNION ALL

    SELECT n + 1
    FROM pattern
    WHERE n < 20
)
SELECT REPEAT('* ', n)
FROM pattern;
