-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-9/problem?isFullScreen=true
-- Problem     Weather Observation Station 9
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-02, 12:51 p.m.
-- Technique   negated-pattern-matching
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters the city column by excluding rows where the first character matches any of the five specified vowel patterns using the distinct keyword to ensure uniqueness.
-- Interview   Before: "How do you filter strings starting with specific characters?" After: "Use the NOT LIKE operator with wildcard patterns to exclude vowels. This approach runs in O(N) time complexity, where N is the number of rows in the station table, while ensuring unique results via the DISTINCT clause."
-- Pitfalls    (1) Failing to include the DISTINCT keyword results in duplicate city names, violating the problem requirement.  (2) Forgetting to account for both uppercase and lowercase vowels if the database collation is case-sensitive.  (3) Using an incorrect wildcard placement that filters based on the entire string rather than just the starting character.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
select distinct city
from station 
where city not like 'A%'
  and city not like 'E%'
  and city not like 'I%'
  and city not like 'O%'
  and city not like 'U%';
