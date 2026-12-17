-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/print-prime-numbers/problem?isFullScreen=true
-- Problem     Print Prime Numbers
-- Difficulty  Medium
-- Subdomain   Alternative Queries
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 03:33 p.m.
-- Technique   recursive-cte-trial-division
-- Time        O(N * sqrt(N))
-- Space       O(N)
-- Insight     The query generates a sequence of integers up to 1000 and filters out composite numbers by verifying that no integer up to the square root of the candidate divides it evenly.
-- Interview   Before: "How would you find primes using SQL?" After: "I used a recursive CTE to generate numbers and a correlated subquery for trial division. This approach runs in O(N * sqrt(N)) time, which is efficient for finding all primes up to 1000."
-- Pitfalls    (1) Failing to include the SQRT(Numbers.n) condition in the subquery leads to unnecessary iterations and potential performance degradation.  (2) Using an incorrect separator character instead of the required ampersand will cause the output format to fail the problem requirements.  (3) Omitting the ORDER BY clause in GROUP_CONCAT results in an incorrectly sorted sequence of prime numbers.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/

WITH RECURSIVE Numbers AS (
    SELECT 2 AS n

    UNION ALL

    SELECT n + 1
    FROM Numbers
    WHERE n < 1000
)
SELECT GROUP_CONCAT(n ORDER BY n SEPARATOR '&')
FROM Numbers
WHERE NOT EXISTS (
    SELECT 1
    FROM Numbers AS N2
    WHERE N2.n < Numbers.n
      AND N2.n <= SQRT(Numbers.n)
      AND Numbers.n % N2.n = 0
);
