-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

with cte as
  (select subject,quiz_date,score,
  row_number() over(partition by subject order by quiz_date) as rn_asc,
  row_number() over(partition by subject order by quiz_date desc) as rn_desc
from daily_quiz_scores)
select subject,quiz_date,score
from cte
where rn_asc = 1 or rn_desc = 1
