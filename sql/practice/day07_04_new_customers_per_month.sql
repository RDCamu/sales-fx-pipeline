-- Day 07 04 Number of new customers per month

SELECT * FROM online_retail_ii
LIMIT 1


SELECT DISTINCT "Customer ID"
FROM online_retail_ii
ORDER BY "Customer ID" 
LIMIT 10


WITH first_order AS (
	SELECT "Customer ID", min(date_trunc('month', "InvoiceDate")) AS first_record
	FROM online_retail_ii
	GROUP BY "Customer ID"
	ORDER BY "Customer ID", 2
)

SELECT first_record AS mon, count("Customer ID")
FROM first_order
GROUP BY 1
ORDER BY 1

-- that was success i think? how else can this be done.