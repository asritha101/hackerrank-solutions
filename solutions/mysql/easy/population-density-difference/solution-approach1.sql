-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/population-density-difference/problem?isFullScreen=true
-- Problem     Population Density Difference
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-08, 03:49 p.m.
-- Technique   aggregate-function-subtraction
-- Time        O(N)
-- Space       O(1)
-- Insight     The query calculates the difference between the maximum and minimum values of the population column by applying aggregate functions over the entire city table.
-- Interview   Before: "How would you find the range of a numerical column?" After: "I would use the MAX and MIN aggregate functions to compute the difference, which runs in O(N) time as it requires a full scan of the table to identify the extreme values."
-- Pitfalls    (1) Failing to account for potential NULL values in the population column, which are ignored by aggregate functions but might affect business logic.  (2) Assuming the table is indexed on population, which would change the performance characteristics from O(N) to O(log N) or O(1) depending on the index structure.
-- ──────────────────────────────────────────────────

select (max(population)) - (min(population)) from city
