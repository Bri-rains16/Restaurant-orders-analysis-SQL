-- 1. view the order_details table
SELECT * FROM order_details;
-- 2. what is the date range of the table?
SELECT MIN(order_date) AS min_date, MAX(order_date) AS max_date
FROM order_details;
-- 3. how many orders made in this date range?
SELECT MIN(order_date) AS min_date, MAX(order_date) AS max_date, COUNT(DISTINCT order_id) AS cnt_orders
FROM order_details;
-- 4. how many orders made within the date range?
SELECT COUNT(*) AS num_orders
FROM order_details;
-- 5. which order had the most number of items?
SELECT order_id, COUNT(item_id) AS cnt_items
FROM order_details
GROUP BY order_id
ORDER BY cnt_items DESC;
-- 6. how many orders had more than 12 items?
SELECT order_id, COUNT(item_id) AS cnt_items
FROM order_details
GROUP BY order_id
HAVING cnt_items > 12;

