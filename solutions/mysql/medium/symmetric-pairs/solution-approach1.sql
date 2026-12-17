-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/symmetric-pairs/problem?isFullScreen=true
-- Problem     Symmetric Pairs
-- Difficulty  Medium
-- Subdomain   Advanced Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 03:21 p.m.
-- Technique   self-join-group-by-having
-- Time        O(N^2)
-- Space       O(N)
-- Insight     The query identifies symmetric pairs by joining the table with itself and filtering for the condition X1 <= Y1, while using a group-by clause to distinguish between distinct pairs and identical pairs that appear twice.
-- Interview   Before: 'How do you handle the case where X equals Y?' After: 'I use a HAVING clause with count(*) > 1 to ensure that identical pairs like (20, 20) are only included if they appear at least twice in the table, resulting in O(N^2) time complexity.'
-- Pitfalls    (1) Failing to account for identical pairs (X=Y) which require a count greater than one to be considered symmetric.  (2) Omitting the X1 <= Y1 condition, which leads to duplicate output rows for every symmetric pair.  (3) Using a simple join without the group-by having clause, which incorrectly includes single instances of X=Y pairs.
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
