USE mobile_money;

-- Number of Fraud cases --
SELECT nameOrig, amount, oldbalanceorg, newbalanceorig, namedest, oldbalancedest, newbalancedest, isfraud, Count(*) over() AS Fraud_transaction
FROM momo_transactions
WHERE isfraud = 1
ORDER BY 8;

SELECT nameOrig, amount, oldbalanceorg, newbalanceorig, namedest, oldbalancedest, newbalancedest, isfraud
FROM momo_transactions
WHERE isfraud = 1
ORDER BY 2 DESC;

-- Fraud percentage --
SELECT Round((((Sum(isFraud))/Count(*)) * 100),2) fraud_percentage 
FROM momo_transactions;

-- FRAUD TYPE COUNT --
SELECT `type`, Count(*) fraud_cases
FROM momo_transactions
WHERE isfraud = 1
Group by `type`
ORDER BY 2;
