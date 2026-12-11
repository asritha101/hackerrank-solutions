-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/earnings-of-employees/problem?isFullScreen=true
-- Problem     Top Earners
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-11, 01:47 p.m.
-- Technique   subquery-aggregation-filter
-- Time        O(N)
-- Space       O(1)
-- Insight     The query identifies the maximum product of salary and months using a subquery, then counts all rows matching that specific maximum value.
-- Interview   Before: "I would group by earnings and sort to find the top." After: "Using a subquery is more efficient at O(N) time, as it avoids sorting the entire dataset while correctly handling multiple employees sharing the same maximum earnings value."
-- Pitfalls    (1) Failing to account for multiple employees having the same maximum earnings by using LIMIT 1 instead of a subquery or filter.  (2) Incorrectly calculating total earnings as just salary or just months instead of the product of both.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT 
    MAX(salary * months),
    COUNT(*)
FROM Employee
WHERE salary * months = (
    SELECT MAX(salary * months)
    FROM Employee
);
