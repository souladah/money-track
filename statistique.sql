USE money_tracker;

SELECT SUM(amount)
FROM transactions
WHERE type = 'income';

SELECT SUM(amount)
FROM transactions
WHERE type = 'expense';

SELECT
    (SELECT SUM(amount) FROM transactions WHERE type = 'income')
    -
    (SELECT SUM(amount) FROM transactions WHERE type = 'expense')
AS balance;

SELECT COUNT(*)
FROM transactions;

SELECT AVG(amount)
FROM transactions
WHERE type = 'expense';

SELECT MAX(amount)
FROM transactions
WHERE type = 'expense';

SELECT MIN(amount)
FROM transactions
WHERE type = 'expense';

SELECT SUM(amount)
FROM transactions
WHERE type = 'expense'
AND MONTH(transaction_date) = 12
AND YEAR(transaction_date) = 2026;

SELECT SUM(amount)
FROM transactions
WHERE type = 'income'
AND MONTH(transaction_date) = 12
AND YEAR(transaction_date) = 2026;