-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/average-population-of-each-continent/problem?isFullScreen=true
-- Problem     Average Population of Each Continent
-- Difficulty  Easy
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:07 p.m.
-- ──────────────────────────────────────────────────

select country.continent, floor(avg(city.population)) from city
inner join country
on city.countrycode = country.code  
group by country.continent
