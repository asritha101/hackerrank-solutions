-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/average-population-of-each-continent/problem?isFullScreen=true
-- Problem     Average Population of Each Continent
-- Difficulty  Easy
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:07 p.m.
-- Technique   inner-join-group-by-aggregation
-- Time        O(N + M)
-- Space       O(K)
-- Insight     The query joins the city and country tables on their shared key and calculates the floor of the average population grouped by continent.
-- Interview   Before: "How would you aggregate data across two related tables?" After: "I would perform an inner join on the foreign key, group by the target attribute, and apply the floor function to the average. This approach runs in O(N + M) time, where N and M are the sizes of the tables."
-- Pitfalls    (1) Using round() instead of floor() violates the requirement to round down to the nearest integer.  (2) Failing to join on the correct matching key columns results in an incorrect population average.  (3) Grouping by the wrong column prevents the correct calculation of average population per continent.
-- ──────────────────────────────────────────────────

select country.continent, floor(avg(city.population)) from city
inner join country
on city.countrycode = country.code  
group by country.continent
