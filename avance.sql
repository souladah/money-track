SELECT
    transactions.*,
    categories.name AS name_category
FROM transactions
INNER JOIN categories
ON transactions.category_id = categories.id;


SELECT
    categories.name,
    COUNT(transactions.id) AS nbr_tr
FROM categories
LEFT JOIN transactions
ON categories.id = transactions.category_id
GROUP BY categories.id, categories.name;


SELECT
    categories.name
FROM categories
LEFT JOIN transactions
ON categories.id = transactions.category_id
WHERE transactions.id IS NULL;


SELECT
    categories.name AS name_category,
    SUM(transactions.amount) AS total_depenses
FROM categories
INNER JOIN transactions
ON categories.id = transactions.category_id
WHERE transactions.type = 'expense'
GROUP BY categories.id, categories.name;


SELECT
    categories.name AS name_category,
    SUM(transactions.amount) AS total_revenus
FROM categories
INNER JOIN transactions
ON categories.id = transactions.category_id
WHERE transactions.type = 'income'
GROUP BY categories.id, categories.name;


SELECT
    categories.name AS category_name,
    SUM(transactions.amount) AS total_depenses
FROM categories
INNER JOIN transactions
ON categories.id = transactions.category_id
WHERE transactions.type = 'expense'
GROUP BY categories.id, categories.name
HAVING total_depenses > 1000;


SELECT
    MONTH(transaction_date) AS mois,
    YEAR(transaction_date) AS annee,
    SUM(amount) AS total_depenses
FROM transactions
WHERE type = 'expense'
GROUP BY YEAR(transaction_date), MONTH(transaction_date)
ORDER BY total_depenses DESC
LIMIT 1;

SELECT *
FROM transactions
WHERE type = 'expense'
AND amount > (
    SELECT AVG(amount)
    FROM transactions
    WHERE type = 'expense'
);

SELECT
    MONTH(transaction_date) AS mois,
    SUM(amount) AS total_depenses
FROM transactions
WHERE type = 'expense'
AND transaction_date BETWEEN '2026-01-01 00:00:00'
AND '2026-02-28 23:59:59'
GROUP BY MONTH(transaction_date)
ORDER BY mois;

