-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/what-type-of-triangle/problem?isFullScreen=true
-- Problem     Type of Triangle
-- Difficulty  Easy
-- Subdomain   Advanced Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-08, 01:52 p.m.
-- Technique   case-when-conditional-logic
-- Time        O(N)
-- Space       O(1)
-- Insight     The query evaluates triangle validity using the triangle inequality theorem before checking side equality conditions in a specific hierarchical order.
-- Interview   Before: "How would you classify these triangles?" After: "I would use a CASE statement to first validate the triangle inequality theorem (A+B>C) in O(N) time, ensuring invalid inputs are caught before checking for Equilateral, Isosceles, or Scalene properties."
-- Pitfalls    (1) Failing to check the triangle inequality theorem first results in incorrect classifications for invalid side lengths.  (2) Ordering the CASE conditions incorrectly, such as checking for Isosceles before Equilateral, causes Equilateral triangles to be mislabeled as Isosceles.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
SELECT
    CASE
        WHEN NOT(A+B>C AND B+C>A AND C+A>B) THEN 'Not A Triangle'
        WHEN A = B AND B = C AND C = A THEN 'Equilateral'
        WHEN A = B OR B = C OR C = A THEN 'Isosceles'
        ELSE 'Scalene' 
    END
FROM TRIANGLES;
