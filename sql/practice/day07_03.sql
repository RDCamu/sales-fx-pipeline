-- Day 07 03 revenue by month by country


SELECT * FROM online_retail_ii
LIMIT 1


SELECT date_trunc('month', "InvoiceDate") AS month
FROM online_retail_ii
GROUP BY 1
ORDER BY 1 asc
LIMIT 10

SELECT "Country", date_trunc('month', "InvoiceDate") AS month, sum("Price" * "Quantity") AS revenue
FROM online_retail_ii
GROUP BY 1, 2

-- checking

SELECT "Country", date_trunc('month', "InvoiceDate") AS month, sum("Price" * "Quantity") AS revenue
FROM online_retail_ii
GROUP BY 1, 2
HAVING "Country" = 'Australia'
