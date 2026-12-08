-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/revising-aggregations-the-average-function/problem?isFullScreen=true
-- Problem     Revising Aggregations - Averages
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-08, 03:42 p.m.
-- Technique   aggregate-function-with-filter
-- Time        O(N)
-- Space       O(1)
-- Insight     The query calculates the arithmetic mean of the population column for all rows matching the specified district filter.
-- Interview   Before: "How would you calculate the average population for a specific district?" After: "I would use the AVG aggregate function combined with a WHERE clause to filter by district, resulting in O(N) time complexity as the database performs a full scan of the table to compute the average."
-- Pitfalls    (1) Failing to use the correct column name 'Population' or 'District' as defined in the schema.  (2) Omitting the WHERE clause, which would calculate the average population across all districts instead of only California.
-- ──────────────────────────────────────────────────

select avg(population) from city where district = 'california';
