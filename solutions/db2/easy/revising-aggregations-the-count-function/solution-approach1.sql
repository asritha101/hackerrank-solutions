-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/revising-aggregations-the-count-function/problem?isFullScreen=true
-- Problem     Revising Aggregations - The Count Function
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-07, 01:59 p.m.
-- Technique   aggregate-count-filter
-- Time        O(N)
-- Space       O(1)
-- Insight     The query filters the dataset by the population threshold before applying the count aggregate function to the remaining rows.
-- Interview   Before: "How would you count specific rows based on a condition?" After: "I use the COUNT function combined with a WHERE clause to filter the population, resulting in O(N) time complexity where N is the number of rows in the table."
-- Pitfalls    (1) Using COUNT(*) instead of COUNT(id) may include rows with null identifiers if the schema allows them.  (2) Failing to include the strict inequality operator > 100000 as specified in the problem statement.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
select count(id) from city where population > 100000;
