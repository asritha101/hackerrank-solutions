-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/asian-population/problem?isFullScreen=true
-- Problem     Population Census 
-- Difficulty  Easy
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:01 p.m.
-- Technique   inner-join-aggregation
-- Time        O(N + M)
-- Space       O(1)
-- Insight     The query performs an inner join on matching country codes and aggregates the population column for all rows where the continent attribute equals 'Asia'.
-- Interview   Before: "How do I calculate the total population for a specific continent across two tables?" After: "Use an INNER JOIN on the shared key columns and apply a SUM aggregate function with a WHERE filter, resulting in O(N + M) time complexity."
-- Pitfalls    (1) Failing to use the correct join condition between CITY.CountryCode and COUNTRY.Code will result in an incorrect Cartesian product.  (2) Omitting the WHERE clause will aggregate the population for all continents instead of filtering specifically for 'Asia'.
-- ──────────────────────────────────────────────────

select sum(city.population) from city  
inner join country  
on city.countrycode = country.code where country.continent = 'Asia'; 
