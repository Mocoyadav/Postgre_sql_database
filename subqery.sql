--- give me all the customer having at least one cancelled order

SELECT * FROM customers

SELECT * FROM orders

SELECT 
    * 
FROM customers as c
LEFT JOIN orders as o ON o.customer_id = c.customer_id 
WHERE o.status = 'cancelled';

-- now use subquery
SELECT
* FROM customers
WHERE customer_id IN (
    SELECT customer_id FROM orders WHERE status = 'cancelled'
);

--GIVe me all the products which are having
-- price > avg price across all products



SELECT * 
FROM products
WHERE price > (
    SELECT ROUND(AVG(price),2) 
    FROM products
    );

--give me sales on category level
-- electronics - 3000
-- clothing -4000


SELECT * FROM orders
SELECT * FROM order_items

SELECT 
    p.category_id,
    SUM(oi.quantity*oi.unit_price) as total_sales
FROM order_items as oi
LEFT JOIN products as p ON p.product_id = oi.product_id
GROUP BY p.category_id 
-- give me category having sales> 500
-- by using subqery

-- this is derived table
SELECT
    c.category_name,
    category_stats.category_sales
FROM (
    SELECT 
    p.category_id as stat_id,
    SUM(oi.quantity*oi.unit_price) as category_sales
FROM order_items as oi
LEFT JOIN products as p ON p.product_id = oi.product_id
GROUP BY p.category_id
) as category_stats

LEFT JOIN categories as c ON c.category_id = category_stats.stat_id
WHERE category_sales>500;