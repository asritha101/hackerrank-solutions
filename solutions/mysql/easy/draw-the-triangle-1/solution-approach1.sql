-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/draw-the-triangle-1/problem?isFullScreen=true
-- Problem     Draw The Triangle 1
-- Difficulty  Easy
-- Subdomain   Alternative Queries
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 03:26 p.m.
-- Technique   recursive-cte-string-repeat
-- Time        O(R^2)
-- Space       O(R)
-- Insight     The recursive CTE generates a descending sequence of integers from 20 down to 1, which the REPEAT function uses to print a decreasing number of asterisks per row.
-- Interview   Before: "How would you generate a pattern of stars without a loop?" After: "I used a recursive CTE to decrement a counter from 20 to 1, then applied REPEAT to print the stars. This approach runs in O(R^2) time complexity due to the string construction across R rows."
-- Pitfalls    (1) Failing to set the base case correctly in the WHERE clause leads to infinite recursion.  (2) Miscalculating the number of asterisks by using n instead of n-1 or vice versa results in an incorrect pattern height.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/

WITH RECURSIVE pattern AS (
    SELECT 20 AS n

    UNION ALL

    SELECT n - 1
    FROM pattern
    WHERE n > 1
)
SELECT REPEAT('* ', n)
FROM pattern;
