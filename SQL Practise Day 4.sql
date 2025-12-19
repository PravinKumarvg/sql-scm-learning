SELECT P.product_name, S.stock 

FROM products AS P  
INNER JOIN inventory AS S ON S.product_id = P.product_id;

SELECT o.order_id, SUM(oi.quantity)

FROM orders AS o
INNER JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.order_id;

SELECT p.product_id, p.product_name
FROM products p
LEFT JOIN order_items oi 
    ON p.product_id = oi.product_id
WHERE oi.order_id IS NULL;

SELECT w.warehouse_id, w.warehouse_name, SUM(i.stock * p.price)
FROM warehouses AS w
INNER JOIN inventory AS i ON i.warehouse_id = w.warehouse_id
INNER JOIN products AS p on p.product_id = i.warehouse_id
GROUP BY w.warehouse_id, w.warehouse_name;

SELECT o.order_id, COUNT(oi.product_id)
FROM orders AS o
INNER JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.order_id;

SELECT product_id, product_name
FROM products
GROUP BY product_id, product_name
HAVING price > (SELECT AVG(price) FROM products);

SELECT customer_id, COUNT(order_id)
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) >  (SELECT AVG(order_count)
FROM (SELECT COUNT(order_id) AS order_count
FROM orders
GROUP BY customer_id));

SELECT 
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_sold
FROM order_items oi
INNER JOIN products p 
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_sold DESC
LIMIT 1;


SELECT oi.order_id,  SUM(quantity * line_price)
FROM order_items as oi 
GROUP BY oi.order_id
HAVING SUM(quantity * line_price) > (SELECT AVG(order_avg) FROM ( SELECT SUM(quantity*line_price) AS order_avg FROM order_items GROUP BY order_id));


SELECT product_id, warehouse_id,

  CASE
    WHEN stock < 500 THEN 'Low Stock'
    WHEN stock BETWEEN 501 AND 1000 THEN 'Meidum Stock'
    WHEN stock > 1000 THEN 'High Stock'
   END AS Stocklabel

FROM inventory;

SELECT order_id, order_date,

   CASE 
     WHEN order_date < NOW() - INTERVAL '10 days' THEN 'Delayed'
     ELSE 'Ontime'

   END AS orderdatelabel

FROM orders;

SELECT product_name 

   CASE
     WHEN price < 200 THEN 'Budget'
     WHEN price BETWEEN 201 AND 800 THEN 'Mid Range'
     WHEN price > 801 THEN 'Premium'

   END AS Pricelabel
FROM products;

SELECT product_id,

    CASE
      WHEN last_movement_date > INTERVAL '90 days' THEN 'Yes'
      ELSE 'NO'

    END AS Datelabel
FROM inventory;

SELECT 
    o.customer_id,
    COUNT(oi.order_id) AS total_orders,
    CASE
       WHEN COUNT(oi.order_id) = 5 THEN 'Frequent'
       ELSE 'Occasional'
    END AS order_count_label
FROM orders AS o
INNER JOIN order_items AS oi 
    ON oi.order_id = o.order_id
GROUP BY o.customer_id;

SELECT *FROM orders
WHERE order_date >= NOW() - INTERVAL '30 days';

SELECT *FROM inventory
WHERE last_movement_date < NOW() - INTERVAL '180 days';

SELECT TO_CHAR(order_date, 'Day') AS day_name
FROM orders;



