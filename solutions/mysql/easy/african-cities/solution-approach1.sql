-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/african-cities/problem?isFullScreen=true
-- Problem     African Cities
-- Difficulty  Easy
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:03 p.m.
-- ──────────────────────────────────────────────────

select city.name from city
inner join country
on city.countrycode = country.code
where country.continent = 'Africa';
