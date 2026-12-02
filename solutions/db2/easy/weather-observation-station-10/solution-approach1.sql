-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-10/problem?isFullScreen=true
-- Problem     Weather Observation Station 10
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-02, 12:54 p.m.
-- Technique   distinct-negated-pattern-matching
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters unique city names by excluding those ending in any of the five standard vowels using a series of negated pattern matching conditions.
-- Interview   Before: "How do I filter rows based on character exclusion?" After: "I use the DISTINCT keyword to remove duplicates and a series of NOT LIKE patterns to exclude names ending in vowels, resulting in O(N) time complexity for the scan."
-- Pitfalls    (1) Failing to use DISTINCT results in duplicate city names, violating the problem requirement.  (2) Omitting one of the five vowels in the NOT LIKE clauses leads to incorrect filtering of city names.  (3) Assuming case-insensitivity without verifying the database collation settings may cause unexpected results if city names contain uppercase vowels.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
select distinct city
from station
where city not like '%a'
  and city not like '%e'
  and city not like '%i'
  and city not like '%o'
  and city not like '%u'; 
