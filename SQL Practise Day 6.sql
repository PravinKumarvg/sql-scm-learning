SELECT P.product_name, w.warehouse_name , SUM(i.stock) AS total_stock_Warehouse
FROM warehouses AS w
INNER JOIN inventory as i ON i.warehouse_id = w.warehouse_id
INNER JOIN products as p ON p.product_id = i.product_id
GROUP BY P.product_name, w.warehouse_name;

SELECT O.order_id, o.customer_id, SUM(oi.quantity) AS totalqunatity, SUM(oi.quantity * oi.line_price) AS Totalvalue  
FROM orders as o
INNER JOIN order_items AS oi on oi.order_id = o.order_id
GROUP BY o.order_id, o.customer_id;

SELECT p.product_name
FROM products AS p 
LEFT JOIN order_items as oi ON oi.product_id = p.product_id
WHERE oi.product_id = NULL;

SELECT P.product_name,w.warehouse_name, SUM(i.stock) AS total_stock_Warehouse
FROM products AS p
INNER JOIN inventory as i ON i.product_id = p.product_id
INNER JOIN warehouses as w ON w.warehouse_id = i.warehouse_id
GROUP BY P.product_name, w.warehouse_name
HAVING SUM(i.stock) < (SELECT AVG(avg_stock) FROM (SELECT P.product_name,w.warehouse_name, SUM(i.stock) AS avg_stock
FROM products AS p
INNER JOIN inventory as i ON i.product_id = p.product_id
INNER JOIN warehouses as w ON w.warehouse_id = i.warehouse_id
GROUP BY P.product_name, w.warehouse_name));

SELECT p.product_name, SUM(oi.quantity)
FROM products AS p
LEFT JOIN order_items AS oi on oi.product_id = p.product_id
GROUP BY product_name
HAVING SUM(oi.quantity) = (SELECT MAX(top_stock) FROM (SELECT p.product_name, SUM(oi.quantity) AS top_stock FROM products as p LEFT JOIN order_items as oi ON oi.product_id = p.product_id GROUP BY p.product_name));

SELECT product_id,stock,
   CASE
      WHEN stock < 100 THEN 'Low stock'
      WHEN stock BETWEEN 101 AND 299 THEN 'Medium stock'
      WHEN stock >= 300 THEN 'High Stock'

    END AS stockcategory
FROM inventory
GROUP BY product_id, stock;

SELECT order_id, customer_id, 
    CASE
       WHEN order_date >= current_date - INTERVAL '7 days' THEN 'Recent Order'
       ELSE 'Old Order'

    END AS orderclassification
FROM orders;

SELECT product_id, last_movement_date
FROM inventory
WHERE last_movement_date >= current_date - INTERVAL '120 days';

SELECT product_id, order_id,quantity,
SUM(quantity) OVER (PARTITION BY product_id ORDER BY order_id)
FROM order_items;

SELECT 
    i.warehouse_id,
    i.product_id,
    i.stock,
    p.price,
    RANK() OVER (
        PARTITION BY i.warehouse_id
        ORDER BY i.stock * p.price DESC
    ) AS value_rank
FROM inventory AS i
INNER JOIN products AS p 
    ON p.product_id = i.product_id;

 