-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-8/problem?isFullScreen=true
-- Problem     Weather Observation Station 8
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-02, 12:48 p.m.
-- Technique   pattern-matching-distinct-filter
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters city names by checking if the first and last characters belong to the set of vowels using SQL pattern matching and removes duplicates with the distinct keyword.
-- Interview   Before: "How would you filter strings based on specific start and end characters?" After: "I used the LIKE operator with wildcards to match vowels at both boundaries. This approach runs in O(N) time, where N is the number of rows, and ensures unique results using DISTINCT."
-- Pitfalls    (1) Failing to use the DISTINCT keyword results in duplicate city names, which violates the problem requirement.  (2) Using incorrect wildcard placement in the LIKE operator fails to capture the required start or end character constraints.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
select distinct city
from station 
where (city like 'A%' or city like 'E%' or city like 'I%' or city like 'O%' or city like 'U%')
and 
(city like '%a' or city like '%e' or city like '%i' or city like '%o' or city like '%u');
