--UNION and union all

-- GIVE me list of users that are there inside the community

SELECT first_name, last_name FROM employees
UNION ALL

SELECT first_name, last_name FROM customers;


SELECT first_name, last_name,'employee' as role FROM employees
UNION -- it remove duplicate names

SELECT first_name, last_name,'customer' as role FROM customers;

--CREate an INdex
CREATE INDEX idx_customer_email ON customers(email);