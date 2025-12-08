SELECT sku_name,supplier_name, lead_time
FROM inventory 
INNER JOIN suppliers ON suppliers.supplier_id = inventory.supplier_id;

SELECT 
    i.sku_name,
    s.carrier,
    s.ship_date,
    w.warehouse_name
FROM shipments AS s
INNER JOIN inventory AS i
    ON i.sku_id = s.sku_id
INNER JOIN warehouses AS w
    ON w.warehouse_id = i.warehouse_id;


SELECT product_sku_id, orders.order_id, SUM(quantity) FROM 
orders
INNER JOIN order_items on order_items.order_id = orders.order_id
GROUP BY product_sku_id, orders.order_id
ORDER BY orders.order_id;

SELECT *FROM orders
LEFT JOIN payments on payments.order_id = orders.order_id
WHERE payments.order_id IS NULL;

SELECT o.customer_name, i.sku_name, oi.quantity 
FROM orders as o
INNER JOIN order_items as oi ON oi.order_id = o.order_id
INNER JOIN inventory as i ON i.product_sku_id = oi.sku_id;


SELECT sku_name, category, SUM(stock)
FROM inventory
GROUP BY sku_name, category
HAVING SUM(stock) > 400;


SELECT supplier_name, AVG(lead_time)
FROM suppliers
GROUP BY supplier_name
HAVING AVG(lead_time) < 15;

SELECT sku_id, SUM(shipped_qty)
FROM shipments
GROUP BY sku_id
HAVING SUM(shipped_qty) > 40;


