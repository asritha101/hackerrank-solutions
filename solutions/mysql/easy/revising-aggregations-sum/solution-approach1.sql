-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/revising-aggregations-sum/problem?isFullScreen=true
-- Problem     Revising Aggregations - The Sum Function
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-08, 03:41 p.m.
-- Technique   aggregate-sum-filter
-- Time        O(N)
-- Space       O(1)
-- Insight     The query filters rows by the district column before calculating the sum of the population field.
-- Interview   Before: "How would you calculate the total population for a specific district?" After: "I would use the SUM aggregate function combined with a WHERE clause to filter by district, resulting in O(N) time complexity as the database performs a full table scan to aggregate the values."
-- Pitfalls    (1) Case sensitivity in the string literal 'California' may cause the query to return no results if the database collation is case-sensitive.  (2) The SUM function returns NULL if no rows match the specified district criteria.
-- ──────────────────────────────────────────────────

select sum(population) from city where district = 'california';
