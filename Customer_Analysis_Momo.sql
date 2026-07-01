USE mobile_money;

-- Customers sending the highest Transactions --
SELECT *
FROM momo_transactions;

SELECT nameOrig, Sum(amount) Total_transactions 
FROM momo_transactions
GROUP BY nameOrig
ORDER BY 2 DESC;

-- TIME ANALYSIS --
SELECT step, Count(*) Transactions 
FROM momo_transactions
GROUP BY step;