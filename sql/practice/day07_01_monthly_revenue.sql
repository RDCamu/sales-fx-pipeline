-- Day 07 01 Monthly Revenue

SELECT * FROM online_retail_ii
LIMIT 1


-- practicing date trunch function
SELECT date_trunc('month', "InvoiceDate")
FROM online_retail_ii
LIMIT 1

SELECT date_trunc('month', "InvoiceDate") AS month, sum("Price" * "Quantity")
FROM online_retail_ii
GROUP BY 1
ORDER BY 1


