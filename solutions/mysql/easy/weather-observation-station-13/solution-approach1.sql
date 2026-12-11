-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-13/problem?isFullScreen=true
-- Problem     Weather Observation Station 13
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-11, 01:53 p.m.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
select ROUND(SUM(LAT_N),4) from station
where LAT_N between 38.7880 and 137.2345;
