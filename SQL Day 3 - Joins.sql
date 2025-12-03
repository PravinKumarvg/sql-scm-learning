
SELECT CATEGORY, SUM(price) AS TotalPrice
FROM products
GROUP BY CATEGORY
HAVING SUM(price) <3000;


SELECT * FROM
order_items
INNER JOIN payments  ON order_items.order_id = payments.order_id;


SELECT * FROM
order_items
FULL OUTER JOIN payments  ON order_items.order_id = payments.order_id;

SELECT * FROM
order_items
LEFT OUTER JOIN payments  ON order_items.order_id = payments.order_id;

SELECT * FROM
order_items
RIGHT OUTER JOIN payments  ON order_items.order_id = payments.order_id;

SELECT * FROM
order_items
LEFT JOIN payments  ON order_items.order_id = payments.order_id;

SELECT * FROM
order_items
RIGHT JOIN payments  ON order_items.order_id = payments.order_id;

SELECT * FROM
employee_projects
LEFT JOIN
salaries on employee_projects.emp_id = salaries.emp_id
WHERE salaries.salary <80000;

SELECT * FROM
employee_projects
FULL OUTER JOIN
attendance on employee_projects.emp_id = attendance.emp_id;

SELECT employee_projects.emp_id, COUNT(*) FROM
employee_projects
FULL OUTER JOIN
attendance on employee_projects.emp_id = attendance.emp_id
GROUP BY employee_projects.emp_id
HAVING COUNT(*) >1;

