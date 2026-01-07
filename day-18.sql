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

WITH cte AS(
  SELECT 
    subject, 
    quiz_date, 
    score, 
    ROW_NUMBER() OVER(PARTITION BY subject ORDER BY quiz_date ASC) AS rownum_first,
    ROW_NUMBER() OVER(PARTITION BY subject ORDER BY quiz_date DESC) AS rownum_last    
  FROM daily_quiz_scores
)
  
SELECT 
  subject,
  MAX(CASE WHEN rownum_first = 1 THEN score END) AS first_score,
  MAX(CASE WHEN rownum_last = 1 THEN score END) AS last_score
from cte
GROUP BY subject
