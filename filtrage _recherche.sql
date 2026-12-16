use money_tracker;
SELECT * from transactions;

SELECT * FROM transactions;

SELECT *
FROM transactions
WHERE type = 'income';

SELECT *
FROM transactions
WHERE type = 'expense';
SELECT *
FROM transactions
WHERE transaction_date BETWEEN '2026-01-01' AND '2026-12-31';
SELECT *
FROM transactions
WHERE amount > 500;

SELECT *
FROM transactions
WHERE category_id = 2;

SELECT *
FROM transactions
WHERE description LIKE '%transport%';

SELECT *
FROM transactions
ORDER BY transaction_date DESC;

SELECT *
FROM transactions
ORDER BY amount DESC;

SELECT *
FROM transactions
ORDER BY amount DESC
LIMIT 5;

SELECT *
FROM transactions
ORDER BY transaction_date DESC
LIMIT 10;