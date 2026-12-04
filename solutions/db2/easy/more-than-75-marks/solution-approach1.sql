-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/more-than-75-marks/problem?isFullScreen=true
-- Problem     Higher Than 75 Marks
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-04, 05:23 p.m.
-- Technique   sql-right-substring-sorting
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The query filters records by a numeric threshold and applies a composite sort key using the rightmost three characters of the name followed by the unique identifier.
-- Interview   Before: "How would you sort by a suffix?" After: "I use the RIGHT function to extract the last three characters for the primary sort key, then append the ID for the secondary sort, resulting in O(N log N) complexity due to the sorting requirement."
-- Pitfalls    (1) Failing to include the secondary sort by ID when names share the same last three characters.  (2) Incorrectly assuming the RIGHT function handles strings shorter than three characters without padding or error.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
select name from students 
where marks > 75
order by right(name, 3), id asc;
