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

WITH daily_counts AS (
    SELECT
        DATE(m.sent_at) AS message_day,
        m.sender_id,
        u.user_name,
        COUNT(m.message_id) AS total_messages,
        DENSE_RANK() OVER (
            PARTITION BY DATE(m.sent_at)
            ORDER BY COUNT(m.message_id) DESC
        ) AS rnk
    FROM
        npn_messages m
    JOIN
        npn_users u
        ON u.user_id = m.sender_id
    GROUP BY
        DATE(m.sent_at), m.sender_id, u.user_name
)
SELECT
    message_day,
    sender_id,
    user_name,
    total_messages
FROM
    daily_counts
WHERE
    rnk = 1
ORDER BY
    message_day;
