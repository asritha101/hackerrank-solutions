-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/name-of-employees/problem?isFullScreen=true
-- Problem     Employee Names
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-04, 05:38 p.m.
-- Technique   simple-select-order-by
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The query retrieves the name column from the Employee table and sorts the resulting set in ascending lexicographical order.
-- Interview   Before: "How would you list all employee names alphabetically?" After: "I would use a SELECT statement with an ORDER BY clause on the name column, which results in O(N log N) time complexity due to the sorting requirement."
-- Pitfalls    (1) Failing to specify the ASC keyword or omitting the ORDER BY clause results in non-deterministic or default ordering.  (2) Assuming the database is case-insensitive without verifying the collation settings for the name column.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/

select name from employee order by name asc;
