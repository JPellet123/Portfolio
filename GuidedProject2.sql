USE menu_items;

SELECT * FROM order_details;

-- Obj 2 What is the date range of the table?
SELECT * FROM order_details
ORDER BY order_date;

Select MIN(order_date) AS "earliest_date", MAX(order_date) AS "latest_date"
FROM order_details;

-- Obj 3 How many orders were made within this date range?
SELECT COUNT(DISTINCT order_id) FROM order_details;

-- Obj 4 How many items were ordered within this date range?
SELECT COUNT(*) FROM order_details;

-- Obj 5 Which orders had the most number of items?
SELECT order_id, COUNT(item_id) AS "num_items"
FROM order_details
GROUP BY order_id
ORDER BY num_items DESC;

-- Obj 6 How many orders had more than 12 items?
SELECT COUNT(*) FROM 

(SELECT order_id, COUNT(item_id) AS "num_items"
FROM order_details
GROUP BY order_id
HAVING num_items > 12) AS num_orders;