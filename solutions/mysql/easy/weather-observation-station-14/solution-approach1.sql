-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-14/problem?isFullScreen=true
-- Problem     Weather Observation Station 14
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-11, 01:55 p.m.
-- Technique   max-aggregation-with-filter
-- Time        O(N)
-- Space       O(1)
-- Insight     The query identifies the maximum value within the filtered subset of northern latitudes and rounds the result to four decimal places.
-- Interview   Before: "How would you find the largest latitude below a specific threshold?" After: "I use a WHERE clause to filter values below 137.2345, then apply MAX and ROUND to extract the result in O(N) time."
-- Pitfalls    (1) Using TRUNCATE instead of ROUND may lead to incorrect results if the problem requires standard rounding behavior.  (2) Failing to filter the LAT_N column before applying the MAX function will return the global maximum instead of the constrained maximum.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
select round(MAX(LAT_N), 4) from station
where LAT_N < 137.2345;
