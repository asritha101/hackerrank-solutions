-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/average-population/problem?isFullScreen=true
-- Problem     Average Population
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-08, 03:45 p.m.
-- Technique   aggregate-function-rounding
-- Time        O(N)
-- Space       O(1)
-- Insight     The query calculates the arithmetic mean of the population column and applies the round function to truncate the result to the nearest integer.
-- Interview   Before: 'How do you calculate the average population?' After: 'I use the AVG aggregate function on the population column and wrap it in ROUND to satisfy the integer requirement, resulting in O(N) time complexity for the full table scan.'
-- Pitfalls    (1) Using ROUND instead of FLOOR may lead to rounding up for values with a decimal part of 0.5 or greater, which contradicts the requirement to round down.  (2) Failing to account for potential NULL values in the population column, as AVG ignores NULLs but might affect the expected average calculation.
-- ──────────────────────────────────────────────────

select round(avg(population)) from city;
