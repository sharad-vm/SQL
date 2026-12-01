sql
-- User's Third Transaction - Uber (DataLemur, Medium)
-- https://datalemur.com/questions/sql-third-transaction

WITH transac_num AS (
  SELECT user_id,
         spend,
         transaction_date, 
         row_number() OVER(
             PARTITION BY user_id 
             ORDER BY transaction_date ASC) 
          AS transaction_num 
  FROM transactions
  )
SELECT user_id, spend, transaction_date
FROM transac_num
WHERE transaction_num = 3;  
