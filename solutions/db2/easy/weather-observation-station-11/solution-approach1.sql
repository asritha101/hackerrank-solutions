-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-11/problem?isFullScreen=true
-- Problem     Weather Observation Station 11
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-02, 12:59 p.m.
-- Technique   regex-like-pattern-filtering
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters unique city names by applying a logical disjunction to identify strings that fail to start or fail to end with any vowel character.
-- Interview   Before: "How would you handle case-insensitive vowel checks?" After: "I used explicit NOT LIKE patterns for both cases. This runs in O(N) time where N is the number of rows, ensuring distinct results as required by the problem statement."
-- Pitfalls    (1) Failing to use the DISTINCT keyword results in duplicate city names, violating the problem requirement.  (2) Neglecting case sensitivity in the LIKE patterns may cause incorrect filtering if the database collation is case-sensitive.  (3) Using AND instead of OR in the WHERE clause incorrectly restricts the result set to cities that satisfy both conditions simultaneously.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
select distinct city 
from station
where (city not like 'A%' and city not like 'E%' and city not like 'I%' and city not like 'O%' and city not like 'U%')
or 
(city not like '%a' and city not like '%e' and city not like '%i'and city not like '%o' and city not like '%u');
