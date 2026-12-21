-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/the-company/problem?isFullScreen=true
-- Problem     New Companies
-- Difficulty  Medium
-- Subdomain   Advanced Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-21, 02:04 p.m.
-- Technique   left-join-distinct-aggregation
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The query aggregates distinct counts of hierarchical entities per company by performing left joins on the company code and grouping the results.
-- Interview   Before: "How do I count unique employees across multiple levels?" After: "Use LEFT JOINs to preserve all companies and apply COUNT(DISTINCT ...) to avoid overcounting duplicate records. This approach runs in O(N log N) time due to the final sorting requirement on the company code."
-- Pitfalls    (1) Failing to use DISTINCT in the COUNT function will result in incorrect totals because the problem statement explicitly notes that tables may contain duplicate records.  (2) Using an INNER JOIN instead of a LEFT JOIN would incorrectly exclude companies that might have no employees or managers assigned to them.  (3) Sorting the company_code numerically instead of lexicographically violates the requirement to treat the code as a string.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT
    c.company_code,
    c.founder,
    COUNT(DISTINCT lm.lead_manager_code),
    COUNT(DISTINCT sm.senior_manager_code),
    COUNT(DISTINCT m.manager_code),
    COUNT(DISTINCT e.employee_code)
FROM Company c
LEFT JOIN Lead_Manager lm
    ON c.company_code = lm.company_code
LEFT JOIN Senior_Manager sm
    ON c.company_code = sm.company_code
LEFT JOIN Manager m
    ON c.company_code = m.company_code
LEFT JOIN Employee e
    ON c.company_code = e.company_code
GROUP BY c.company_code, c.founder
ORDER BY c.company_code;
