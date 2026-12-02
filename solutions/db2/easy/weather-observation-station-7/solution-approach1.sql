-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-7/problem?isFullScreen=true
-- Problem     Weather Observation Station 7
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-02, 12:42 p.m.
-- Technique   distinct-pattern-matching
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters unique city names by checking if the final character matches any of the five specified vowels using the SQL LIKE operator.
-- Interview   Before: "How would you extract unique city names ending in vowels?" After: "I use the DISTINCT keyword to remove duplicates and a series of OR conditions with the LIKE operator to match the last character, resulting in O(N) time complexity."
-- Pitfalls    (1) Failing to use the DISTINCT keyword results in duplicate city names, violating the problem requirement.  (2) Omitting one of the five vowels in the OR conditions leads to incomplete result sets.  (3) Using incorrect wildcard placement, such as 'a%', would match cities starting with the vowel instead of ending with it.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
select distinct city
from station 
where city like '%a'
   or city like '%e'
   or city like '%i'
   or city like '%o'
   or city like '%u';
