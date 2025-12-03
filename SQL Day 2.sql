select SUM(unit_price) FROM products;
SELECT ROUND(AVG(unit_price),2) FROM products;
SELECT COUNT(*) FROM products;
SELECT MAX(replacement_cost) FROM products;
SELECT MIN(replacement_cost) FROM products;

SELECT category, SUM(unit_price)
FROM products
GROUP BY category;

SELECT category, SUM(unit_price)
FROM products
WHERE product_name IN ('Turmeric Powder 500g','Basmati Rice 5kg','Soda 330ml')
GROUP BY category; 

SELECT category, AVG(unit_price)
FROM products
WHERE product_name IN ('Turmeric Powder 500g','Basmati Rice 5kg','Soda 330ml')
GROUP BY category; 

SELECT category, SUM(unit_price)
FROM products
WHERE product_name IN ('Turmeric Powder 500g','Basmati Rice 5kg','Soda 330ml')
GROUP BY category
LIMIT 2;

SELECT category, SUM(unit_price) as Totalprice
FROM products
WHERE product_name IN ('Turmeric Powder 500g','Basmati Rice 5kg','Soda 330ml')
GROUP BY category
ORDER BY Totalprice DESC;

SELECT warehouse_id, SUM(freight) as Totalfreight
FROM shipments
WHERE shipped_date BETWEEN '2025-10-01' AND '2025-11-03'
GROUP BY warehouse_id
ORDER BY Totalfreight DESC;

SELECT warehouse_id, SUM(freight) as Totalfreight
FROM shipments
WHERE shipped_date BETWEEN '2025-10-01' AND '2025-11-03'
GROUP BY warehouse_id
HAVING SUM(freight) < 200
ORDER BY Totalfreight DESC;

SELECT warehouse_id, COUNT(freight) 
FROM shipments
WHERE shipped_date BETWEEN '2025-10-01' AND '2025-11-03'
GROUP BY warehouse_id
HAVING COUNT(freight) < 4;

SELECT category, COUNT(*)
FROM products
WHERE product_name IN ('Turmeric Powder 500g','Basmati Rice 5kg','Soda 330ml')
GROUP BY category
HAVING COUNT(*) < 20;
