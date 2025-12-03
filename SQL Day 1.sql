SELECT*FROM suppliers;

SELECT *
FROM products
WHERE price >50000;

SELECT DISTINCT sku FROM products;

SELECT DISTINCT part FROM forecast;

SELECT COUNT(*) FROM forecast;

SELECT COUNT(part) FROM forecast;

SELECT COUNT(DISTINCT part) FROM forecast;

SELECT COUNT(location) FROM inventory;

SELECT SUM(stock) as Totalstock 
FROM inventory
WHERE location = 'Chennai_DC';

SELECT product_id FROM inventory
WHERE stock > 20 and reorder_point < 30;

SELECT product_id FROM inventory
WHERE location <> 'Chennai_DC';

SELECT COUNT(*) FROM forecast
WHERE quantity > 10000;

SELECT COUNT(DISTINCT part) FROM forecast
WHERE quantity > 10000;

SELECT * FROM products
WHERE price >2000
ORDER BY product_name DESC;

SELECT * FROM inventory
LIMIT 1;

SELECT * FROM products
WHERE price >2000
ORDER BY product_name DESC
LIMIT 3;

SELECT * FROM forecast
WHERE fcdate BETWEEN '2025-01-01' AND '2025-01-31';


SELECT * FROM forecast
WHERE fcdate NOT BETWEEN '2025-01-01' AND '2025-01-31';

SELECT * FROM forecast
WHERE part IN ('Parta');

SELECT * FROM orders
WHERE status NOT IN ('Delivered');

SELECT * FROM products
WHERE sku NOT LIKE '%M';

SELECT * FROM products
WHERE product_name LIKE '%a'
ORDER BY sku DESC;