-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/sql-projects/problem?isFullScreen=true
-- Problem     SQL Project Planning
-- Difficulty  Medium
-- Subdomain   Advanced Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 03:11 p.m.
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
