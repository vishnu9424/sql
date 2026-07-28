-- Q11. Display Employee Names in Uppercase 
SELECT UPPER(CONCAT(first_name, ' ', last_name)) AS Employee_Name FROM employees;
DESCRIBE employees;

-- Q12. Display Customer Names in Lowercase
SELECT LOWER(CONCAT(first_name, ' ', last_name)) AS Customer_Name FROM customers;

-- Q13. Find Length of Product Names 
SELECT product_name, LENGTH(product_name) AS Name_Length FROM products;

-- Q14. Display First Three Characters of Every Product
SELECT product_name, LEFT(product_name, 3) AS First_Three_Characters FROM products; 

SELECT product_name, REPLACE(product_name, 'Ltd', 'Limited') AS Updated_Product_Name FROM products;



