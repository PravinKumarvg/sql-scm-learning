SELECT now();            -- timestamptz (recommended)
SELECT current_timestamp;-- same as now()
SELECT clock_timestamp();-- wall-clock now (changes within a statement)
SELECT transaction_timestamp();

SELECT current_date;
SELECT CURRENT_TIME;
SELECT CURRENT_TIMESTAMP;
SELECT LOCALTIME;
SELECT now() AT TIME ZONE 'Asia/Kolkata';

SELECT
  EXTRACT(YEAR  FROM now())  AS yr,
  EXTRACT(MONTH FROM now())  AS mon,
  EXTRACT(DOW   FROM now())  AS weekday,  -- 0=Sunday … 6=Saturday
  EXTRACT(HOUR  FROM now())  AS hr;

SELECT DATE_TRUNC('month', ship_date)::date As MONTH , count(*)
FROM shipments
GROUP BY 1
ORDER BY 1;

SELECT

EXTRACT(YEAR FROM orders.order_date) AS orderyr,
EXTRACT(MONTH FROM orders.order_date)  AS mon,
EXTRACT(QUARTER FROM orders.order_date)  AS Qtr,
EXTRACT(DOW   FROM orders.order_date)  AS weekday,  -- 0=Sunday … 6=Saturday
EXTRACT(HOUR FROM order_date::timestamp) AS hr

FROM orders; 

SELECT orders.order_date, age(orders.order_date)
FROM orders;

SELECT to_char(orders.order_date, 'Month YYYY')
FROM orders;

SELECT to_char(orders.order_date, 'DD-MM-YYYY')
FROM orders;

SELECT sku_id, SUM(shipped_qty * price_per_unit) AS TotalshipValue
FROM shipments
GROUP BY sku_id;

SELECT (Line_price/quantity) AS priceperunit
FROM order_items;

SELECT sku , week, AVG(demand)
FROM demand_history
GROUP BY sku, week;

SELECT order_id, (SUM(line_price) - COALESCE(SUM(payments.amount), 0)) AS Outstandingamount FROM 
order_items LEFT JOIN payments ON order_items.order_id = payments.order_id
GROUP BY order_id;


SELECT UPPER(sku_name)
FROM inventory;

SELECT orders.customer_name ||'-'|| orders.status AS orderstatus
FROM orders;

SELECT LOWER(LEFT(emp_name, 1)) || '_' || LOWER(dept) || '@company.com' 
    AS employeemailid
FROM employees;


SELECT LEFT(sku_name, 3) AS first3letter
FROM inventory;

SELECT 'SKU: ' || sku_id || ' shipped by ' || carrier AS shippinglabel
FROM shipments;

SELECT * FROM inventory
WHERE price_per_unit > (SELECT AVG(price_per_unit) FROM inventory);

SELECT *
FROM inventory
WHERE sku_name IN (SELECT sku_name FROM inventory WHERE category = 'Electronics');

SELECT sku_id, SUM(demand)
FROM demand_history
GROUP BY sku_id
HAVING SUM(demand) > (SELECT AVG(demand) FROM demand_history);

SELECT A.col, B.col
FROM table A
JOIN table B ON A.some_field = B.some_field;

SELECT DISTINCT e1.emp_name , e2.emp_name
FROM employees e1
JOIN employees e2 on e1.dept = e2.dept
WHERE e1.emp_id != e2.emp_id;


SELECT DISTINCT s1.sku_id , s2.sku_id
FROM shipments s1
JOIN shipments s2 on s1.shipped_qty = s2.shipped_qty
where s1.shipment_id != s2.shipment_id;

