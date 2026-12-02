-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-5/problem?isFullScreen=true
-- Problem     Weather Observation Station 5
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-02, 12:23 p.m.
-- Technique   order-by-length-and-lexicographical
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The query sorts the city names by length and then alphabetically to isolate the extreme values using the limit clause.
-- Interview   Before: "How do I find the shortest and longest strings with tie-breaking rules?" After: "I use ORDER BY with multiple columns to handle length and alphabetical sorting, then limit to 1. This runs in O(N log N) time due to sorting, which is efficient for this dataset."
-- Pitfalls    (1) Failing to include the secondary alphabetical sort column causes incorrect tie-breaking when multiple cities share the same minimum or maximum length.  (2) Using incorrect sort directions for length in the second query results in retrieving the wrong city for the longest name.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
select city, length(city) 
from station 
order by length(city) asc, city asc
limit 1;
select city, length(city)
from station 
order by length(city) desc, city ASC
limit 1;
