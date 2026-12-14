-- !Give me total count customers on our plateform

SELECT * FROM customers;

SELECT
 COUNT(*) AS cust_count,
 COUNT(phone) AS cust_with_phone
FROM customers;

SELECT COUNT(DISTINCT country) from customers;

-- GIve me total revenue across all orders till now
SELECT
    order_item_id,
    quantity,
    unit_price,
    quantity*unit_price AS total_selling_val
FROM order_items;

SELECT SUM(quantity*unit_price) as total_revenue FROM order_items;

-- ! give average price of product across all products

SELECT
    ROUND(AVG(price),2) as avg_price
FROM products;

-- give me min and max price across all products

SELECT price FROM products ORDER BY price ASC LIMIT 1;

SELECT MIN(price) as min_price, MAX(price) as max_price
FROM products;

-- more aggregate func
SELECT* FROM products

SELECT COUNT (*) FROM products 

--Give me total products in each category

SELECT
category_id, COUNT(*)
FROM products
GROUP BY category_id;

-- GIVE me  total number of active and inactive
-- products in each category

SELECT
category_id, is_active, COUNT(*)
FROM products
GROUP BY category_id,is_active;

--include category name in the result

SELECT
    p.category_id,
    c.category_name,
    COUNT(*)
FROM products as p
LEFT JOIN categories as c ON c.category_id = p.category_id
GROUP BY p.category_id, c.category_id;

--Give me the total number of products in each category
-- ans give me categories having > 5 products

SELECT category_id, count(*)
FROM products
GROUP BY category_id
HAVING COUNT(*)>5;

-- FInd departments having more than one employee,
-- where their combined salary of whole department exceeds 20000
SELECT 
    department_id,
    COUNT(*),
    SUM(salary) as total_dep_salary
FROM employees
WHERE manager_id IS NOT NULL
GROUP BY department_id
HAVING COUNT(*)>1 ;