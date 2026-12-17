-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/sql-projects/problem?isFullScreen=true
-- Problem     SQL Project Planning
-- Difficulty  Medium
-- Subdomain   Advanced Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 03:11 p.m.
-- Technique   row-number-difference-grouping
-- Time        O(N log N)
-- Space       O(N)
-- Insight     Subtracting a sequential row number from the start date creates a constant group identifier for consecutive tasks, allowing aggregation of project boundaries.
-- Interview   Before: "How would you group non-contiguous records into continuous ranges?" After: "I used a window function to generate a sequence, then subtracted it from the date to normalize consecutive tasks into a single group. This approach runs in O(N log N) time due to sorting, effectively handling the project duration constraints."
-- Pitfalls    (1) Failing to account for the gap between tasks when calculating the project group identifier.  (2) Incorrectly ordering the final result set by ignoring the secondary requirement to sort by start date when durations are equal.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/

SELECT
    MIN(Start_Date) AS start_date,
    MAX(End_Date) AS end_date
FROM (
    SELECT
        Task_ID,
        Start_Date,
        End_Date,
        DATE_SUB(
            Start_Date,
            INTERVAL ROW_NUMBER() OVER (ORDER BY Start_Date) DAY
        ) AS project_group
    FROM Projects
) AS T
GROUP BY project_group
ORDER BY
    DATEDIFF(MAX(End_Date), MIN(Start_Date)) ASC,
    start_date ASC;
