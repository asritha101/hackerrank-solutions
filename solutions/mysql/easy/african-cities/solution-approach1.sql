-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/african-cities/problem?isFullScreen=true
-- Problem     African Cities
-- Difficulty  Easy
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:03 p.m.
-- Technique   inner-join-filter
-- Time        O(N + M)
-- Space       O(N + M)
-- Insight     The query retrieves city names by performing an inner join on the matching country code columns and filtering the result set by the continent attribute.
-- Interview   Before: "How would you retrieve data across two related tables?" After: "I use an INNER JOIN on the shared key columns to combine the tables, then apply a WHERE clause to filter by continent, resulting in O(N + M) time complexity where N and M are the table sizes."
-- Pitfalls    (1) Failing to specify the join condition leads to a Cartesian product, which significantly degrades performance.  (2) Using an incorrect column name for the join key will result in a syntax error or empty result set.  (3) Omitting the WHERE clause returns all cities regardless of their continent.
-- ──────────────────────────────────────────────────

select city.name from city
inner join country
on city.countrycode = country.code
where country.continent = 'Africa';
