-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/full-score/problem?isFullScreen=true
-- Problem     Top Competitors
-- Difficulty  Medium
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:34 p.m.
-- Technique   multi-table-join-aggregation
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The query identifies hackers with multiple full-score submissions by joining four tables and filtering groups where the count of distinct challenge IDs exceeds one.
-- Interview   Before: "How would you find top performers across multiple tables?" After: "I join Hackers, Submissions, Challenges, and Difficulty, then filter by matching scores. Using GROUP BY and HAVING COUNT(DISTINCT challenge_id) > 1 ensures we only count unique full-score challenges, achieving O(N log N) complexity due to sorting."
-- Pitfalls    (1) Failing to use DISTINCT in the COUNT function, which would incorrectly count multiple full-score submissions for the same challenge.  (2) Forgetting to join the Difficulty table, which is required to determine the maximum score for each challenge level.  (3) Incorrectly grouping by only hacker_id, which may cause issues in some SQL modes if the name column is not included in the GROUP BY clause.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT
    H.hacker_id,
    H.name
FROM Hackers H
JOIN Submissions S
    ON H.hacker_id = S.hacker_id
JOIN Challenges C
    ON S.challenge_id = C.challenge_id
JOIN Difficulty D
    ON C.difficulty_level = D.difficulty_level
WHERE S.score = D.score
GROUP BY H.hacker_id, H.name
HAVING COUNT(DISTINCT S.challenge_id) > 1
ORDER BY
    COUNT(DISTINCT S.challenge_id) DESC,
    H.hacker_id ASC;
