USE mobile_money;
SELECT * 
FROM mm_transactions;

CREATE TABLE momo_transactions
LIKE mm_transactions;

INSERT INTO momo_transactions
SELECT *
FROM mm_transactions;

WITH duplicate_cte AS 
(
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY `type`, amount, nameOrig, oldbalanceOrg, newbalanceOrig, nameDest, oldbalanceDest, newbalanceDest, isFraud, isFlaggedFraud) AS row_num
FROM momo_transactions
)
SELECT *
FROM duplicate_cte
WHERE row_num > 1;

SELECT  DISTINCT `type`
FROM momo_transactions;
