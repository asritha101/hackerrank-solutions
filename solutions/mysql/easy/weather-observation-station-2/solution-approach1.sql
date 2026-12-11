-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-2/problem?isFullScreen=true
-- Problem     Weather Observation Station 2
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-11, 01:50 p.m.
-- Technique   aggregate-sum-rounding
-- Time        O(N)
-- Space       O(1)
-- Insight     The query computes the sum of all entries in the specified columns and applies rounding to two decimal places as a final transformation step.
-- Interview   Before: "How would you calculate the total latitude and longitude?" After: "I use the SUM aggregate function on both columns and wrap them in ROUND(..., 2) to meet the precision requirement. This approach runs in O(N) time complexity, where N is the number of rows in the STATION table."
-- Pitfalls    (1) Failing to include the second argument in the ROUND function, which defaults to zero decimal places instead of the required two.  (2) Applying the ROUND function before the SUM aggregate, which leads to incorrect results due to premature rounding of individual values.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT
        ROUND(SUM(LAT_N),  2) AS LAT,
        ROUND(SUM(LONG_W), 2) AS LON
FROM STATION;
