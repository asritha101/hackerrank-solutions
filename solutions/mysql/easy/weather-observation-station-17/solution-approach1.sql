-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-17/problem?isFullScreen=true
-- Problem     Weather Observation Station 17
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-11, 02:01 p.m.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
select round(long_w, 4) from station
where lat_n > 38.7780
order by lat_n
limit 1;
