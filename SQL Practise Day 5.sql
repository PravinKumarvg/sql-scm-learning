SELECT product_name, stock,
   CASE 
     WHEN stock <=500 THEN 'LOW'
     WHEN stock BETWEEN 501 AND 1000 THEN 'MEDIUM'
     WHEN stock >1000 THEN 'HIGH'
   END AS stockcatgeory

FROM products;

SELECT product_name, price,
    CASE
       WHEN price <1000 THEN 'Budget'
       WHEN price BETWEEN 1000 AND 20000 THEN 'MID-RANGE'
       WHEN price >20000 THEN 'PREMIUM'
    END AS Priceband
FROM products;

SELECT o.order_id, o.customer_name, SUM(oi.quantity), 

    CASE
       WHEN SUM(quantity)>5 THEN 'Bulk Order'
       ELSE 'Normal Order'
    END AS status 
FROM orders as o
INNER JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.order_id;

SELECT p.product_name, w.warehouse_name, p.stock
FROM products AS p
INNER JOIN warehouses as w ON w.warehouse_id = p.warehouse_id
GROUP BY p.product_name, w.warehouse_name, p.stock;

SELECT o.order_id, o.customer_name, SUM(oi.quantity) AS Total_quantity
FROM orders AS o
INNER JOIN order_items as oi ON oi.order_id = o.order_id
GROUP BY o.order_id, o.customer_name;

SELECT p.product_name,  SUM(oi.quantity) AS sold_qty
FROM products AS p
INNER JOIN order_items as oi ON oi.product_id = p.product_id
GROUP BY p.product_name;

SELECT product_name, price
FROM products
GROUP BY product_name, price
HAVING price > (SELECT AVG(price) FROM products);

SELECT product_name, stock
FROM products
GROUP BY product_name, stock
HAVING stock < (SELECT AVG(avg_stock) FROM(SELECT product_name, SUM(stock) AS avg_stock FROM products GROUP BY product_name));

SELECT p.product_name,  SUM(oi.quantity) AS sold_qty
FROM products AS p
INNER JOIN order_items as oi ON oi.product_id = p.product_id
GROUP BY p.product_name
HAVING SUM(oi.quantity) = (SELECT MAX( Highsold_qty)
FROM( SELECT p.product_name, SUM(oi.quantity) AS Highsold_qty
FROM products AS p
INNER JOIN order_items as oi ON oi.product_id = p.product_id
GROUP BY p.product_name) as t);

SELECT order_id
FROM orders 
WHERE order_date >= current_date - INTERVAL '30 days';




