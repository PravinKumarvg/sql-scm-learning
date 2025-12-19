SELECT sku_id, sku_name, category, stock

FROM inventory

ORDER BY sku_name ;

SELECT sku_id, sku_name
FROM inventory
WHERE category = 'Electronics'
ORDER BY price DESC;

SELECT supplier_name
FROM suppliers
WHERE lead_time <= 12;

SELECT *FROM warehouses
WHERE location = 'Chennai';

SELECT * FROM orders
where order_date BETWEEN '2025-01-01' AND '2025-01-31';


SELECT sku_name, supplier_name, lead_time
FROM inventory 
INNER JOIN suppliers ON suppliers.supplier_id = inventory.supplier_id;

SELECT sku_name, warehouse_name, location
FROM inventory
INNER JOIN warehouses ON warehouses.warehouse_id = inventory.warehouse_id;


SELECT
    o.order_id,
    o.customer_name,
    w.sku_name,
    oi.quantity,
    oi.line_price
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN inventory AS w
    ON w.sku_id = oi.sku_id;

SELECT ship_date, carrier, sku_name, shipped_qty
FROM shipments 
INNER JOIN inventory ON inventory.sku_id = shipments.sku_id;

SELECT * FROM orders;

SELECT sku_id, sku_name, SUM(stock * price) 
FROM inventory
GROUP BY sku_id, sku_name
ORDER BY SUM(stock * price) DESC;

SELECT category , SUM(stock * price)
FROM inventory
GROUP BY category
HAVING SUM(stock * price) >300;

SELECT o.customer_name, o.order_id,SUM(line_price) FROM
orders AS o
INNER JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.customer_name, o.order_id;


SELECT
  i.sku_name,
  i.sku_id,
  SUM(s.shipped_qty) AS shipped_total
FROM inventory AS i
LEFT JOIN shipments AS s
  ON i.sku_id = s.sku_id
GROUP BY i.sku_name, i.sku_id
HAVING COALESCE(SUM(s.shipped_qty), 0) >= 50;

SELECT s.supplier_name, sku_name, AVG(lead_time)
FROM suppliers AS s
INNER JOIN inventory as i on i.supplier_id = s.supplier_id
GROUP BY s.supplier_name, i.sku_name;


SELECT sku_name, stock,
   CASE 
     WHEN stock BETWEEN 101 AND 299 THEN 'MODERATE'
     WHEN stock >= 300 THEN 'Healthy'
     WHEN stock >100 THEN 'Low'
   END AS health_label

FROM inventory;


SELECT sku_id, sku_name, price FROM inventory 
WHERE price > (SELECT AVG(price) FROM inventory);


SELECT
  i.sku_name,
  i.category,
  MAX(i.price) AS max_price
FROM inventory AS i
GROUP BY i.sku_name, i.category
HAVING MAX(i.price) = (
  SELECT MAX(i2.price)
  FROM inventory AS i2
  WHERE i2.category = i.category
);


SELECT sku_name, price,category, DENSE_RANK() OVER (PARTITION
BY category ORDER BY price DESC ) AS price_rank
FROM inventory;  

SELECT sku_id, ship_date, shipped_qty, SUM(shipped_qty) OVER(PARTITION
BY sku_id ORDER BY ship_date) 
FROM shipments ;





