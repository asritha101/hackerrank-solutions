-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/symmetric-pairs/problem?isFullScreen=true
-- Problem     Symmetric Pairs
-- Difficulty  Medium
-- Subdomain   Advanced Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 03:21 p.m.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
select distinct
    f1.x,
    f1.y
from functions f1
join functions f2
    on f1.x = f2.y
    and f1.y = f2.x
where f1.x <= f1.y 
group by f1.x, f1.y 
having 
    f1.x < f1.y 
    or count(*) > 1
order by f1.x asc;
