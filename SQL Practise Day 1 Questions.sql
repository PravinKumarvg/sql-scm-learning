SELECT sku_name ,SUM(stock)
FROM inventory
GROUP BY(sku_name);

SELECT * FROM inventory
WHERE category = 'Electronics';

SELECT * FROM inventory
WHERE stock < 150;

SELECT * FROM inventory
WHERE category = 'Electronics'
ORDER BY price_per_unit DESC;

SELECT * FROM inventory
ORDER BY price_per_unit DESC
LIMIT 3;

SELECT category, SUM(stock) AS Totalstock
FROM inventory
GROUP BY (category);

SELECT category, AVG(price_per_unit) AS Avgprice
FROM inventory
GROUP BY (category);

SELECT supplier_id, COUNT(sku_name)
FROM inventory
GROUP BY(supplier_id);

SELECT sku_name, SUM(stock * price_per_unit) AS Stock_value
FROM inventory
GROUP BY(sku_name);

SELECT warehouse_id, SUM(stock * price_per_unit) AS Stock_value
FROM inventory
GROUP BY(warehouse_id);


