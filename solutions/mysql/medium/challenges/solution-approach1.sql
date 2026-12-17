-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/challenges/problem?isFullScreen=true
-- Problem     Challenges
-- Difficulty  Medium
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:51 p.m.
-- Technique   group-by-having-subquery-filtering
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The query filters hackers by retaining only those whose challenge count matches the global maximum or appears exactly once across all hackers.
-- Interview   Before: "How do I filter groups based on aggregate conditions?" After: "I use a HAVING clause with subqueries to identify the maximum count and unique counts, ensuring O(N log N) performance due to sorting and grouping operations."
-- Pitfalls    (1) Failing to account for the requirement that duplicate counts must be excluded unless they equal the maximum challenge count.  (2) Incorrectly grouping by hacker_id without including the name in the group by clause, which causes errors in non-aggregated columns.  (3) Misinterpreting the exclusion rule by failing to verify that counts appearing more than once are only valid if they represent the maximum.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
select h.hacker_id, h.name, count(c.challenge_id) as total_challenges 
from hackers h 
inner join challenges c 
on h.hacker_id = c.hacker_id 
group by h.hacker_id, h.name
HAVING
    total_challenges = (
        select max(challenge_count)
        from(
            select count(*) as challenge_count
            from challenges 
            group by hacker_id
        ) as T
    )
    or total_challenges in (
        select challenge_count
        from (
            select count(*) as challenge_count
            from challenges 
            group by hacker_id
        ) as T
        group by challenge_count
        having count(*) = 1
    )
order by 
    total_challenges desc,
    h.hacker_id asc;
