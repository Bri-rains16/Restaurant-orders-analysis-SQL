USE restaurant_db;
-- 1. view menu_items table
SELECT *  FROM menu_items;
-- 2. the number of items on the menu
SELECT count(item_name)
FROM menu_items;
-- 3. what are the least and most expensive items on the menu
SELECT *
FROM menu_items
ORDER BY price
LIMIT 1;

SELECT *
FROM menu_items
ORDER BY price DESC
LIMIT 1;
-- 4. how many italian dishes are on the menu?
SELECT COUNT(item_name)
FROM menu_items
WHERE category = "Italian";
-- 5. what are the least and most expensive italian dishes?
SELECT *
FROM menu_items
WHERE category = "Italian"
ORDER BY price
LIMIT 1;

SELECT *
FROM menu_items
WHERE category = "Italian"
ORDER BY price DESC
LIMIT 1;
-- 6. how many dishes in each category?
SELECT category, count(*) AS count
FROM menu_items
GROUP BY category;
-- 7. average dish price within each category?
SELECT category, AVG(price) AS average_price
FROM menu_items
GROUP BY category;