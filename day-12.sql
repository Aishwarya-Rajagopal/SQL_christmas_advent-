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

with cte AS
  (select u.user_id,user_name,count(message_id) as msg_count,date(sent_at) as date_sent,
  dense_rank() over(partition by date(sent_at) order by count(message_id) desc) as rn
from npn_users u
left join npn_messages m
on u.user_id=m.sender_id
group by u.user_id,date(sent_at)
  ) select user_id,user_name,msg_count,date_sent
from cte
where rn = 1
  order by date_sent;
