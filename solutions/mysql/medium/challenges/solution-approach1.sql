-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/challenges/problem?isFullScreen=true
-- Problem     Challenges
-- Difficulty  Medium
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 02:51 p.m.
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
