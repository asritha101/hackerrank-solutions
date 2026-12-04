-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/salary-of-employees/problem?isFullScreen=true
-- Problem     Employee Salaries
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-04, 05:41 p.m.
-- Technique   simple-select-filter-sort
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The query filters the employee dataset based on salary and tenure thresholds before ordering the resulting names by their unique identifier.
-- Interview   Before: "How would you retrieve specific employee names based on salary and tenure?" After: "I would use a SELECT statement with WHERE clauses for the salary and months conditions, followed by an ORDER BY clause. This approach runs in O(N log N) time due to the sorting requirement."
-- Pitfalls    (1) Using an incorrect comparison operator like >= instead of > for the salary threshold.  (2) Failing to include the ORDER BY clause, which violates the requirement to sort by employee_id.  (3) Misinterpreting the tenure condition as inclusive of 10 months instead of strictly less than 10.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
select name from employee where salary > 2000
and months < 10 order by employee_id asc;
