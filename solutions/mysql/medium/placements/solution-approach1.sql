-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/placements/problem?isFullScreen=true
-- Problem     Placements
-- Difficulty  Medium
-- Subdomain   Advanced Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-17, 03:16 p.m.
-- Technique   multi-table-inner-join
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The query joins the students table with their friends and two instances of the packages table to compare salaries and filter for those where the friend's salary exceeds the student's salary.
-- Interview   Before: "How would you compare related records across three tables?" After: "I use multiple inner joins to link students to their friends and their respective salary packages, then filter by the salary condition. This approach runs in O(N log N) time due to the final sort operation."
-- Pitfalls    (1) Failing to join the packages table twice results in an inability to compare the student's salary with their friend's salary.  (2) Ordering by the student's salary instead of the friend's salary violates the problem's specific output requirement.  (3) Using an outer join instead of an inner join may include students without friends or salary data, violating the problem constraints.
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
