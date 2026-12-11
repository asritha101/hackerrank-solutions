-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-17/problem?isFullScreen=true
-- Problem     Weather Observation Station 17
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-11, 02:01 p.m.
-- Technique   filter-sort-limit
-- Time        O(N log N)
-- Space       O(1)
-- Insight     The query identifies the record with the minimum latitude exceeding the specified threshold by sorting the filtered subset and selecting the first entry.
-- Interview   Before: "How would you find the longitude for the smallest latitude above a specific value?" After: "I filter the table for latitudes greater than 38.7780, sort them in ascending order, and limit the result to one row. This approach runs in O(N log N) time due to the sorting requirement."
-- Pitfalls    (1) Failing to use the ROUND function results in incorrect precision for the output.  (2) Omitting the ORDER BY clause makes the LIMIT 1 result non-deterministic.  (3) Using an incorrect comparison operator instead of strictly greater than 38.7780 violates the problem constraints.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
select round(long_w, 4) from station
where lat_n > 38.7780
order by lat_n
limit 1;
