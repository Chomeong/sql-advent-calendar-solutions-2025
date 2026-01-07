-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH cte AS(
  SELECT 
    DATE(npn_messages.sent_at) as date_recap, 
    npn_users.user_name AS most_active_user, 
    COUNT(npn_messages.message_id) AS sent_messages, 
    RANK() OVER(PARTITION BY DATE(npn_messages.sent_at) ORDER BY COUNT(message_id) DESC) AS message_rank
  FROM npn_messages JOIN npn_users ON npn_messages.sender_id = npn_users.user_id
  GROUP BY DATE(npn_messages.sent_at), 2
)

SELECT date_recap, most_active_user, sent_messages
FROM cte 
WHERE message_rank = 1
ORDER BY date_recap ASC
