select*from products

SELECT 
product_id,
product_name AS "P_name",
stock_quantity

From products;

SELECT * FROM customers

SELECT DISTINCT country FROM customers;

SELECT * FROM products
WHERE price>200;

SELECT * FROM products
WHERE stock_quantity > 0
AND price > 150;

SELECT * FROM products
WHERE stock_quantity = 0 OR price < 150;

--Give me product which are not active
SELECT * FROM products
WHERE NOT is_active

--Give me the products having price > 120 and price < 200

SELECT * FROM products
WHERE price > 120 
AND price < 200

SELECT * FROM products
WHERE price BETWEEN 120 AND 200;

SELECT * FROM products
WHERE category_id = 1
OR category_id = 3
OR category_id = 4;

SELECT * FROM products 
WHERE category_id IN (1,3,4,5);

INSERT INTO products
(product_name,price,stock_quantity,category_id)
VALUES
('Wireless keyboard','200','2','1'),
('Wireless light','150','4','1'),
('Wireless headphone','230','0','1')


SELECT * FROM products
WHERE product_name LIKE 'Wireless%'

DELETE FROM products
where product_id = '32'

SELECT *FROM customers
WHERE phone IS NULL

SELECT 
first_name,
last_name,
COALESCE(phone,'Phone number unavailable'),
COALESCE(city,'No city')

city
FROM customers;

--give me products in lowest price to expensive 
SELECT *FROM products
ORDER BY price ASC --ASC: ascending order DESC: decending order

SELECT * FROM products
ORDER BY category_id DESC

--Give me products from cheap to expensive in every category

SELECT *FROM products
ORDER BY category_id DESC,price ASC;

SELECT * FROM products
ORDER BY price DESC
LIMIT 5

--pagination
SELECT * FROM products
ORDER BY product_id
LIMIT 5
OFFSET 5;