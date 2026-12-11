-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-14/problem?isFullScreen=true
-- Problem     Weather Observation Station 14
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-11, 01:55 p.m.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
select round(MAX(LAT_N), 4) from station
where LAT_N < 137.2345;
