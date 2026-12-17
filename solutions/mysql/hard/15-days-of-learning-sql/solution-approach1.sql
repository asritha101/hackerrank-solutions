-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/15-days-of-learning-sql/problem?isFullScreen=true
-- Problem     15 Days of Learning SQL
-- Difficulty  Hard
-- Subdomain   Advanced Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:59 p.m.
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
