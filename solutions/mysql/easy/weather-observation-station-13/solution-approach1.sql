-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-13/problem?isFullScreen=true
-- Problem     Weather Observation Station 13
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-11, 01:53 p.m.
-- Technique   aggregate-sum-with-range-filter
-- Time        O(N)
-- Space       O(1)
-- Insight     The query calculates the sum of the LAT_N column for rows falling within the inclusive range of 38.7880 and 137.2345, then rounds the result to four decimal places.
-- Interview   Before: I would use a filter and then sum the values. After: I used the BETWEEN operator for O(N) time complexity to filter the range and the ROUND function to satisfy the four-decimal precision requirement specified in the problem.
-- Pitfalls    (1) Using BETWEEN is inclusive, which may include boundary values if the problem strictly required exclusive bounds.  (2) Rounding the final sum instead of individual values can lead to precision differences if not handled as specified.  (3) Failing to account for the specific decimal precision requirement of four places as requested.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
select ROUND(SUM(LAT_N),4) from station
where LAT_N between 38.7880 and 137.2345;
