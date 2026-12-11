-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-15/problem?isFullScreen=true
-- Problem     Weather Observation Station 15
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-11, 01:57 p.m.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
select round(long_w,4)
from station
where lat_n < 137.2345
order by lat_n desc limit 1
