-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/occupations/problem?isFullScreen=true
-- Problem     Occupations
-- Difficulty  Medium
-- Subdomain   Advanced Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-21, 02:01 p.m.
-- Technique   row-number-partition-pivot
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The solution assigns a sequential rank to each name within its occupation group, then pivots the data by grouping these ranks to align names across columns.
-- Interview   Before: "How would you pivot categorical data into columns?" After: "I use ROW_NUMBER() to create a grouping key for each occupation, then aggregate with conditional MAX to pivot. This runs in O(N log N) time due to the sorting required for the window function."
-- Pitfalls    (1) Failing to use an ORDER BY clause in the window function, which prevents consistent alphabetical sorting of names within each occupation column.  (2) Omitting the GROUP BY rn clause, which would cause the aggregation to collapse all rows into a single result set instead of maintaining the row-based structure.  (3) Using SUM instead of MAX in the conditional aggregation, which would fail because names are strings and cannot be summed.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT
    MAX(CASE WHEN Occupation = 'Doctor' THEN Name END) AS Doctor,
    MAX(CASE WHEN Occupation = 'Professor' THEN Name END) AS Professor,
    MAX(CASE WHEN Occupation = 'Singer' THEN Name END) AS Singer,
    MAX(CASE WHEN Occupation = 'Actor' THEN Name END) AS Actor
FROM
(
    SELECT
        Name,
        Occupation,
        ROW_NUMBER() OVER (
            PARTITION BY Occupation
            ORDER BY Name
        ) AS rn
    FROM OCCUPATIONS
) AS temp
GROUP BY rn
ORDER BY rn;
