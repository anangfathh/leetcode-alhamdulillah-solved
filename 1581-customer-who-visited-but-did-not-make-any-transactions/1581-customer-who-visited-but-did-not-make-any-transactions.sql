# Write your MySQL query statement below
SELECT v.customer_id, COUNT(*) as count_no_trans
FROM Visits v
LEFT JOIN (SELECT * FROM Transactions) as t
ON v.visit_id = t.visit_id
WHERE t.visit_id IS NULL
GROUP BY v.customer_id

-- Synced seamlessly with LeetHub Pro
-- Pro features: https://bit.ly/leethubpro | Free version: https://bit.ly/leethubv4
-- Get it here: https://chromewebstore.google.com/detail/bcilpkkbokcopmabingnndookdogmbna