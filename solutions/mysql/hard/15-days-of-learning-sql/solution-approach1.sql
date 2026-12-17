-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/15-days-of-learning-sql/problem?isFullScreen=true
-- Problem     15 Days of Learning SQL
-- Difficulty  Hard
-- Subdomain   Advanced Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:59 p.m.
-- Technique   recursive-cte-correlated-subquery
-- Time        O(D * H * S)
-- Space       O(D + S)
-- Insight     The query identifies hackers who submitted on every day from the start date to the current date by comparing the count of distinct submission dates to the elapsed contest duration.
-- Interview   Before: "How do I track cumulative participation?" After: "Use a correlated subquery to count distinct submission dates per hacker up to the current day, ensuring it matches the day index. This approach runs in O(D * H * S) time, where D is contest days, H is hackers, and S is submissions."
-- Pitfalls    (1) Failing to account for the cumulative requirement where a hacker must have submitted on every single day from March 01 up to the current date.  (2) Incorrectly handling ties for the maximum number of submissions by failing to sort by hacker_id ascending as required by the problem statement.  (3) Miscalculating the date range in the DATEDIFF function, which must include the current day to correctly validate the continuous submission streak.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/

WITH RECURSIVE contest_dates AS (
    SELECT DATE('2016-03-01') AS submission_date

    UNION ALL

    SELECT DATE_ADD(submission_date, INTERVAL 1 DAY)
    FROM contest_dates
    WHERE submission_date < '2016-03-15'
),

daily_submissions AS (
    SELECT
        submission_date,
        hacker_id,
        COUNT(*) AS total_submissions
    FROM Submissions
    GROUP BY submission_date, hacker_id
),

ranked_hackers AS (
    SELECT
        submission_date,
        hacker_id,
        total_submissions,
        ROW_NUMBER() OVER (
            PARTITION BY submission_date
            ORDER BY total_submissions DESC, hacker_id ASC
        ) AS rn
    FROM daily_submissions
)

SELECT
    D.submission_date,

    (
        SELECT COUNT(*)
        FROM Hackers H
        WHERE (
            SELECT COUNT(DISTINCT S.submission_date)
            FROM Submissions S
            WHERE S.hacker_id = H.hacker_id
              AND S.submission_date BETWEEN '2016-03-01'
              AND D.submission_date
        ) = DATEDIFF(D.submission_date, '2016-03-01') + 1
    ) AS unique_hackers,

    R.hacker_id,
    H.name

FROM contest_dates D

LEFT JOIN ranked_hackers R
    ON D.submission_date = R.submission_date
    AND R.rn = 1

LEFT JOIN Hackers H
    ON R.hacker_id = H.hacker_id

ORDER BY D.submission_date
