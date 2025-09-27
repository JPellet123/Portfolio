SELECT * FROM order_details;
/*
ALTER TABLE order_details
CHANGE COLUMN `ï»¿order_details_id` `order_details_id` INT;
*/

SELECT * FROM menu_items;
/*
ALTER TABLE menu_items
CHANGE COLUMN `ï»¿menu_item_id` `menu_item_id` INT;
*/

USE menu_items;

-- Obj 1. View menu items table
SELECT * FROM menu_items;

-- Obj 2. Count Menu Items
SELECT COUNT(*) FROM menu_items;

-- Obj 3. Least Expensive
SELECT * FROM menu_items 
ORDER BY Price ASC
LIMIT 1;

-- Obj 3. Most Expensive
SELECT * FROM menu_items 
ORDER BY Price DESC
LIMIT 1;

-- Obj 4. Count Italian Dishes
SELECT count(*) FROM menu_items
WHERE category = "Italian";

-- Obj 5. Least Expensive Italian
SELECT * FROM menu_items
WHERE category = "Italian"
ORDER BY Price ASC
LIMIT 1;

-- Obj 5. Most Expensive Italian
SELECT * FROM menu_items
WHERE category = "Italian"
ORDER BY Price DESC
LIMIT 1;

-- Obj 6. Count dishes group by category
SELECT COUNT(*) FROM menu_items
GROUP BY category;

-- Obj 7. AVG price by category
SELECT AVG(Price) AS 'avg_price'
FROM menu_items
GROUP BY category;



