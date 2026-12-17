-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/placements/problem?isFullScreen=true
-- Problem     Placements
-- Difficulty  Medium
-- Subdomain   Advanced Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 03:16 p.m.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
select s.name 
from students s
join friends f 
    on s.id = f.id 
join packages p1
    on s.id = p1.id
join packages p2
    on f.friend_id = p2.id 
where p2.salary > p1.salary 
order by p2.salary asc; 
