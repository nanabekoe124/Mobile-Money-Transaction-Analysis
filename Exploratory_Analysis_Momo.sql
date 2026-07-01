USE mobile_money;

-- Total Transactions --
SELECT count(*) AS total_transactions
FROM momo_transactions;

-- Total Amount --
SELECT SUM(amount) Total_Amount
FROM momo_transactions;

-- AVERAGE TRANSACTION SIZE --

SELECT AVG(amount)
FROM momo_transactions;

-- LARGEST TRANSACTION --

SELECT * 
FROM momo_transactions
ORDER BY amount DESC
LIMIT 20;

-- MOST USED TRANSACTION TYPE --

SELECT `type`, COUNT(*) AS TRANSACTIONS 
FROM momo_transactions
GROUP BY `type`
ORDER BY 2 DESC;

-- AVERAGE TRANSACTIONS PER TYPE --

SELECT `type`, ROUND(AVG(amount), 2) AVG_TYPE_TRANSACTIONS
FROM momo_transactions
GROUP BY `type`;
