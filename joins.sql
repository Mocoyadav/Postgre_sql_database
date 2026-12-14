-- ! give me all order including employee details of the employee who processed
-- ! that order
-- only include orders punched by employees

SELECT order_date AS date_ FROM orders;

SELECT *
FROM orders AS o
 INNER JOIN employees AS e ON e.employee_id = o.employee_id;

 SELECT * FROM employees

 --give me all orders and include employee details of employee who processed
 -- that order and if it is directly coming from customer keep emplyee 
 -- detail empty

SELECT * FROM orders
 SELECT o.status,
 o.order_id,
 e.email,
 e.first_name
 FROM orders as o
 LEFT JOIN employees as e ON o.employee_id = e.employee_id;


 SELECT o.status,
 o.order_id,
 e.email,
 e.first_name
 FROM orders as o
 RIGHT JOIN employees as e ON o.employee_id = e.employee_id;


 SELECT o.status,
 o.order_id,
 e.email,
 e.first_name
 FROM orders as o
 FULL OUTER JOIN employees as e ON o.employee_id = e.employee_id;

 SELECT *
 FROM tshirt
 CROSS JOIN sizes;


 -- give me all customers who did not place any order

SELECT 
c.first_name,
c.email,
o.status,
o.order_id
FROM customers as c
LEFT JOIN orders as o ON o.customer_id = c.customer_id
WHERE o.status IS NULL;

-- give me order which have been void
SELECT *
FROM orders as o
LEFT JOIN payments as p ON p.order_id = o.order_id
WHERE p.payment_id IS NULL

-- ! Give information about all orders that are there in the DB
-- ! Include info about order_items, product, customer and category the product belongs to

SELECT
o.order_id,
o.status,
oi.product_id,
oi.unit_price,
p.product_name,
p.price,
c.category_name,
cu.first_name,
cu.last_name
FROM orders as o
LEFT JOIN order_items as oi ON oi.order_id = o.order_id
LEFT JOIN products as p ON p.product_id = oi.product_id
LEFT JOIN categories as c ON c.category_id = p.category_id
LEFT JOIN customers as cu ON cu.customer_id = o.customer_id;

--Give me info about employees including their manager's info
SELECT 
    emp.first_name as "Employee First Name",
    emp.last_name as "Employee Last Name",
    manager_tbl.first_name as "Manager First Name",
    manager_tbl.last_name as "Manager Last Name"

FROM employees as emp
LEFT JOIN employees as manager_tbl ON emp.manager_id = manager_tbl.employee_id;