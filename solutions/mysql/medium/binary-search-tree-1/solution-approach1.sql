-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/binary-search-tree-1/problem?isFullScreen=true
-- Problem     Binary Tree Nodes
-- Difficulty  Medium
-- Subdomain   Advanced Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-21, 02:03 p.m.
-- Technique   case-when-subquery-classification
-- Time        O(N^2)
-- Space       O(N)
-- Insight     The query classifies nodes by checking if the parent is null for the root, or if the node value is absent from the set of all non-null parent values for leaves.
-- Interview   Before: "How would you identify tree node types using SQL?" After: "I use a CASE statement to check for root nodes via NULL parents and leaf nodes by verifying the absence of the current node in the parent column, resulting in O(N^2) time complexity due to the subquery."
-- Pitfalls    (1) Failing to filter out NULL values in the subquery can lead to incorrect leaf identification if the NOT IN operator encounters a NULL.  (2) Ordering the output by N is required by the problem statement but easily forgotten.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT
    N,
    CASE
        WHEN P IS NULL THEN 'Root'
        WHEN N NOT IN (SELECT P FROM BST WHERE P IS NOT NULL) THEN 'Leaf'
        ELSE 'Inner'
    END AS Node_Type
FROM BST
ORDER BY N;
