# Write your MySQL query statement below
SELECT round(sum(if(a1.event_date = DATE_ADD(a2.first_date, INTERVAL 1 DAY),1,0))/(SELECT count(distinct player_id) from Activity), 2) as fraction
FROM Activity a1
JOIN (SELECT player_id, MIN(event_date) AS first_date
    FROM Activity
    GROUP BY player_id) AS a2 ON a1.player_id = a2.player_id


-- Synced seamlessly with LeetHub Pro
-- Pro features: https://bit.ly/leethubpro | Free version: https://bit.ly/leethubv4
-- Get it here: https://chromewebstore.google.com/detail/bcilpkkbokcopmabingnndookdogmbna