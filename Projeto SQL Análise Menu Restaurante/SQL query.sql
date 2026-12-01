-- Restaurant Orders Analysis (MySQL)
-- Database: restaurant_db (menu_items, order_details)
-- See restaurant_db_data_dictionary.csv for field descriptions

use restaurant_db;

-- Explore the menu items table
-- (menu_items)

-- How many items are on the menu?
SELECT COUNT(menu_item_id)
FROM menu_items;

-- What are the cheapest and the most expensive items?
SELECT *
FROM menu_items
ORDER BY price;

SELECT *
FROM menu_items
ORDER BY price DESC;

-- How many Italian dishes are on the menu?
SELECT COUNT(category)
FROM menu_items
WHERE category = "Italian";

-- What are the cheapest and the most expensive Italian dishes?
SELECT *
FROM menu_items
WHERE category = "Italian"
ORDER BY price;

SELECT *
FROM menu_items
WHERE category = "Italian"
ORDER BY price DESC;

-- How many dishes are in each category?
SELECT category, COUNT(category)
FROM menu_items
GROUP BY category;

-- What is the average dish price in each category?
SELECT category, COUNT(category) AS TOTAL_ITEMS, AVG(price) AS AVG_PRICE
FROM menu_items
GROUP BY category;

-- Now, explore the order details table
-- (order_details)

-- What date range does this table cover?
SELECT MIN(order_date) AS first_order, MAX(order_date) AS last_order
FROM order_details;

-- How many orders were placed in this period?
SELECT COUNT(DISTINCT(order_id))
FROM order_details;

-- How many individual items were sold in this period?
SELECT COUNT(item_id)
FROM order_details;

-- Which orders had the most items?
SELECT order_id, COUNT(item_id)
FROM order_details
GROUP BY order_id
ORDER BY COUNT(item_id) DESC;

-- How many orders had more than 12 items?
SELECT COUNT(*) FROM
(SELECT order_id, COUNT(item_id)
FROM order_details
GROUP BY order_id
HAVING COUNT(item_id) > 12) AS num_orders;

-- Join the menu and order tables
SELECT *
FROM order_details
JOIN menu_items ON order_details.item_id = menu_items.menu_item_id;

-- Which items were ordered the most and the least? Which categories are they in?
SELECT menu_items.item_name, menu_items.category, COUNT(order_details.item_id) AS total_orders
FROM order_details
JOIN menu_items ON order_details.item_id = menu_items.menu_item_id
GROUP BY order_details.item_id
ORDER BY total_orders DESC;

-- Which 5 orders generated the most revenue?
SELECT order_details.order_id, sum(menu_items.price) as total_order_price
FROM order_details
JOIN menu_items ON order_details.item_id = menu_items.menu_item_id
GROUP BY order_details.order_id
ORDER BY total_order_price DESC
LIMIT 5;


-- Break down the 5 highest-revenue orders by category. What do they have in common?
SELECT order_id, category, COUNT(item_id) AS num_items
FROM order_details od LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
WHERE order_id IN (440, 2075, 1957, 330, 2675)
GROUP BY order_id, category;
