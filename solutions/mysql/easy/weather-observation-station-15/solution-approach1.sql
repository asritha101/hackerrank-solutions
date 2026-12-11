-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-15/problem?isFullScreen=true
-- Problem     Weather Observation Station 15
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-11, 01:57 p.m.
-- Technique   filter-sort-limit
-- Time        O(N log N)
-- Space       O(1)
-- Insight     The query filters rows by a latitude threshold, sorts the remaining records by latitude in descending order, and selects the longitude of the top record.
-- Interview   Before: "How would you find the longitude associated with the maximum latitude below a specific value?" After: "I filter the dataset using a WHERE clause, sort by latitude descending, and limit to one result. This approach runs in O(N log N) time due to sorting, where N is the number of rows."
-- Pitfalls    (1) Failing to use the ROUND function to meet the four decimal place requirement.  (2) Using an incorrect comparison operator instead of the strictly less than requirement.  (3) Omitting the DESC keyword, which would return the smallest latitude instead of the largest.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
select round(long_w,4)
from station
where lat_n < 137.2345
order by lat_n desc limit 1
