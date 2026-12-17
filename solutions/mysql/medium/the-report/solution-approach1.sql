-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/the-report/problem?isFullScreen=true
-- Problem     The Report
-- Difficulty  Medium
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:23 p.m.
-- Technique   non-equi-join-conditional-sorting
-- Time        O(N * M) where N is students and M is g…
-- Space       O(N)
-- Insight     The query uses a non-equi join to map marks to grades and applies conditional sorting logic to handle the distinct ordering requirements for grades above and below eight.
-- Interview   Before: "How do I handle different sorting rules for the same column?" After: "Use a CASE statement within the ORDER BY clause to apply conditional sorting logic. This approach runs in O(N * M) time, effectively managing the requirement to sort by name for high grades and marks for low grades."
-- Pitfalls    (1) Failing to use a non-equi join with BETWEEN, which is required to map individual student marks to the grade ranges defined in the Grades table.  (2) Incorrectly ordering the CASE statements in the ORDER BY clause, which causes the secondary sorting criteria for grades below eight to be ignored.  (3) Omitting the conditional logic for the Name column, which results in displaying names for students with grades lower than eight instead of the required NULL string.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT
    CASE
        WHEN G.Grade >= 8 THEN S.Name
        ELSE 'NULL'
    END AS Name,
    G.Grade,
    S.Marks
FROM Students S
JOIN Grades G
ON S.Marks BETWEEN G.Min_Mark AND G.Max_Mark
ORDER BY
    G.Grade DESC,
    CASE WHEN G.Grade >= 8 THEN S.Name END ASC,
    CASE WHEN G.Grade < 8 THEN S.Marks END ASC;
