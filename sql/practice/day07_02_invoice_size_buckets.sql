-- Day 07 02 a CASE bucketing of invoice size

SELECT * FROM online_retail_ii
LIMIT 1


-- let's define invoice size by the number of unique items on it. Assuming every row of has is
-- a unique stockcode

SELECT "Invoice", count(*) AS item_count FROM online_retail_ii GROUP BY "Invoice"


SELECT DISTINCT(item_count), max(item_count) AS max
FROM (SELECT count(*) AS item_count FROM online_retail_ii GROUP BY "Invoice")
ORDER BY 1 ASC


SELECT item_count, count(*)
FROM (SELECT count(*) AS item_count FROM online_retail_ii GROUP BY "Invoice")
GROUP BY item_count
ORDER BY 2 ASC


SELECT "Invoice", item_count,
	CASE 
		WHEN item_count < 20 THEN 'Small'
		WHEN item_count < 100 THEN 'Medium'
		ELSE 'large'
	END AS "Invoice Size"
FROM (SELECT count(*) AS item_count, "Invoice" FROM online_retail_ii GROUP BY "Invoice")
ORDER BY 2 desc
LIMIT 10

-- bakit nag-eerror yung nasa ilalim. that's my first attempt actually
SELECT "Invoice",
	CASE item_count
		WHEN < 20 THEN 'Small'
		WHEN < 100 THEN 'Medium'
		ELSE 'large'
	END AS "Invoice Size"
FROM (SELECT count(*) AS item_count, "Invoice" FROM online_retail_ii GROUP BY "Invoice")
LIMIT 10