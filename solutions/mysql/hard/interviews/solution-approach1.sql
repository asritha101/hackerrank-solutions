-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/interviews/problem?isFullScreen=true
-- Problem     Interviews
-- Difficulty  Hard
-- Subdomain   Advanced Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 03:24 p.m.
-- Technique   multi-table-left-join-aggregation
-- Time        O(N log N) due to sorting and grouping
-- Space       O(N) where N is the number of records i…
-- Insight     The query aggregates statistics across multiple joined tables and filters out contests where all four sum metrics are zero using a HAVING clause.
-- Interview   Before: "How do I handle missing stats for contests?" After: "Use LEFT JOINs to preserve all contests, then aggregate with COALESCE to treat nulls as zero. The O(N log N) complexity ensures efficient grouping and sorting, while the HAVING clause correctly excludes contests with zero total activity across all metrics."
-- Pitfalls    (1) Failing to use COALESCE on aggregated sums results in null values instead of zero for contests with no associated stats.  (2) Incorrectly filtering in the WHERE clause instead of the HAVING clause removes contests before aggregation is complete.  (3) Grouping by insufficient columns causes incorrect aggregation results for contests sharing the same ID but different metadata.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/

SELECT
    C.contest_id,
    C.hacker_id,
    C.name,
    COALESCE(SUM(SS.total_submissions), 0) AS total_submissions,
    COALESCE(SUM(SS.total_accepted_submissions), 0) AS total_accepted_submissions,
    COALESCE(SUM(VS.total_views), 0) AS total_views,
    COALESCE(SUM(VS.total_unique_views), 0) AS total_unique_views

FROM Contests C

LEFT JOIN Colleges CL
    ON C.contest_id = CL.contest_id

LEFT JOIN Challenges CH
    ON CL.college_id = CH.college_id

LEFT JOIN (
    SELECT
        challenge_id,
        SUM(total_submissions) AS total_submissions,
        SUM(total_accepted_submissions) AS total_accepted_submissions
    FROM Submission_Stats
    GROUP BY challenge_id
) SS
    ON CH.challenge_id = SS.challenge_id

LEFT JOIN (
    SELECT
        challenge_id,
        SUM(total_views) AS total_views,
        SUM(total_unique_views) AS total_unique_views
    FROM View_Stats
    GROUP BY challenge_id
) VS
    ON CH.challenge_id = VS.challenge_id

GROUP BY
    C.contest_id,
    C.hacker_id,
    C.name

HAVING
    SUM(COALESCE(SS.total_submissions, 0)) > 0
    OR SUM(COALESCE(SS.total_accepted_submissions, 0)) > 0
    OR SUM(COALESCE(VS.total_views, 0)) > 0
    OR SUM(COALESCE(VS.total_unique_views, 0)) > 0

ORDER BY C.contest_id;
















