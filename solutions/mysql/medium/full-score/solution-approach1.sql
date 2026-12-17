-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/full-score/problem?isFullScreen=true
-- Problem     Top Competitors
-- Difficulty  Medium
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:34 p.m.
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
