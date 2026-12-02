-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-12/problem?isFullScreen=true
-- Problem     Weather Observation Station 12
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-02, 01:04 p.m.
-- Technique   negated-pattern-matching
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters unique city names by excluding those starting or ending with any vowel using a series of negated pattern matching conditions.
-- Interview   Before: "How do I filter strings based on multiple character constraints?" After: "Use the NOT LIKE operator with wildcard patterns to exclude specific prefixes and suffixes. This approach runs in O(N) time, where N is the number of rows in the table, ensuring all duplicates are removed via DISTINCT."
-- Pitfalls    (1) Failing to include both uppercase and lowercase vowel patterns in the NOT LIKE clauses.  (2) Forgetting the DISTINCT keyword, which is required to prevent duplicate city names in the output.  (3) Misinterpreting the requirement to exclude both start and end vowels as an OR condition instead of an AND condition.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
SELECT DISTINCT CITY
FROM STATION
WHERE CITY NOT LIKE 'A%'
  AND CITY NOT LIKE 'E%'
  AND CITY NOT LIKE 'I%'
  AND CITY NOT LIKE 'O%'
  AND CITY NOT LIKE 'U%'
  AND CITY NOT LIKE '%a'
  AND CITY NOT LIKE '%e'
  AND CITY NOT LIKE '%i'
  AND CITY NOT LIKE '%o'
  AND CITY NOT LIKE '%u';
