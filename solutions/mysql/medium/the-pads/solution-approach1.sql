-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/the-pads/problem?isFullScreen=true
-- Problem     The PADS
-- Difficulty  Medium
-- Subdomain   Advanced Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-08, 03:39 p.m.
-- Technique   string-concatenation-and-aggregation
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The solution utilizes string concatenation and aggregation functions to format output while applying specific sorting criteria for both individual records and grouped occupation counts.
-- Interview   Before: "How would you format and aggregate data from a single table?" After: "I used CONCAT and GROUP BY to meet the requirements. The time complexity is O(N log N) due to the sorting operations required for both the alphabetical name list and the ordered occupation counts."
-- Pitfalls    (1) Failing to use LOWER() on the occupation name in the second query results in incorrect output format.  (2) Incorrectly ordering the second query by failing to include the occupation name in the ORDER BY clause when counts are equal.  (3) Omitting the plural 's' suffix in the second query output string violates the specified format.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT CONCAT(NAME, '(', LEFT(OCCUPATION, 1), ')')
FROM OCCUPATIONS
ORDER BY NAME;
SELECT CONCAT(
    'There are a total of ',
    COUNT(*),
    ' ',
    LOWER(OCCUPATION),
    's.'
)
FROM OCCUPATIONS
GROUP BY OCCUPATION
ORDER BY COUNT(*), OCCUPATION;
