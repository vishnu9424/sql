-- Q36. Products Never Ordered 


SELECT p.product_id, p.product_name FROM products p LEFT JOIN order_items oi ON p.product_id = oi.product_id WHERE oi.product_id IS NULL;

-- Q37. Employees Without Orders 
SELECT e.employee_id, e.first_name,e.last_name FROM employees e LEFT JOIN orders o ON e.employee_id = o.employee_id WHERE o.order_id IS NULL;

-- Q38. Customers Without Reviews 
SELECT c.customer_id, c.first_name, c.last_name FROM customers c LEFT JOIN reviews r ON c.customer_id = r.customer_id WHERE r.customer_id IS NULL;

-- Q39. Categories Without Products 
SELECT c.category_id,c.category_name FROM categories c LEFT JOIN products p ON c.category_id = p.category_id WHERE p.product_id IS NULL;

-- Q40. Orders Without Payments
SELECT o.order_id,o.order_date, o.order_status FROM orders o LEFT JOIN payments p ON o.order_id = p.order_id WHERE p.order_id IS NULL;