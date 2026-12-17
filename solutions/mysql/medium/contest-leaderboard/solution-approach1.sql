-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/contest-leaderboard/problem?isFullScreen=true
-- Problem     Contest Leaderboard
-- Difficulty  Medium
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:54 p.m.
-- Technique   nested-aggregation-group-by
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The query calculates the maximum score per challenge for each hacker using a subquery, then aggregates these maximums to compute the total score while filtering out zero-score participants.
-- Interview   Before: "How do I handle multiple submissions for the same challenge?" After: "Use a subquery to group by hacker and challenge to find the MAX(score) first. This ensures O(N log N) complexity while correctly excluding total scores of 0 using the HAVING clause."
-- Pitfalls    (1) Failing to filter out hackers with a total score of 0 using the HAVING clause as required by the problem statement.  (2) Grouping by hacker_id without including the name in the GROUP BY clause, which causes errors in non-aggregated columns.  (3) Incorrectly summing all submission scores instead of summing only the maximum score per challenge.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT
    H.hacker_id,
    H.name,
    SUM(T.max_score) AS total_score
FROM Hackers H
JOIN (
    SELECT
        hacker_id,
        challenge_id,
        MAX(score) AS max_score
    FROM Submissions
    GROUP BY hacker_id, challenge_id
) T
    ON H.hacker_id = T.hacker_id
GROUP BY H.hacker_id, H.name
HAVING total_score > 0
ORDER BY
    total_score DESC,
    H.hacker_id ASC;
