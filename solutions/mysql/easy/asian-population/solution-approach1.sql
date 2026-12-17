-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/asian-population/problem?isFullScreen=true
-- Problem     Population Census 
-- Difficulty  Easy
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:01 p.m.
-- ──────────────────────────────────────────────────

select sum(city.population) from city  
inner join country  
on city.countrycode = country.code where country.continent = 'Asia'; 
