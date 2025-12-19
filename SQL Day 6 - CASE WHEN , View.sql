
SELECT sku_name,price_per_unit,
  CASE
    WHEN price_per_unit BETWEEN 1001 AND 10000 THEN 'MID Price'
    WHEN price_per_unit > 10000 THEN 'High Price'
    ELSE 'Normal'
  END AS price_band
FROM inventory;


SELECT sku_name, stock,
  CASE
    WHEN stock BETWEEN 1 AND 200 THEN 'Need Reorder Point'
    WHEN stock > 200 THEN 'No Reorder Needed'
    ELSE 'Out of Stock'  -- handles 0 or NULL if you want
  END AS reorder_status
FROM inventory;



SELECT
  sku_id,
  SUM(CASE WHEN carrier = 'BlueDart'  THEN 1 ELSE 0 END) AS bluedart_count,
  SUM(CASE WHEN carrier = 'Delhivery' THEN 1 ELSE 0 END) AS delhivery_count,
  SUM(CASE WHEN carrier = 'EKart'     THEN 1 ELSE 0 END) AS ekart_count
FROM shipments
GROUP BY sku_id;


SELECT sku_name, UNITPRICE - COALESCE(DISCOUNT,0) AS FinalPrice

FROM price;

SELECT CAST('10' AS INTEGER);

SELECT '12'::INTEGER;

SELECT CHAR_LENGTH(CAST(unitprice AS VARCHAR(255))) AS digit_count
FROM price;

SELECT(
  SUM(CASE WHEN carrier = 'BlueDart'  THEN 1 ELSE 0 END) /NULLIF(
  SUM(CASE WHEN carrier = 'Delhivery' THEN 1 ELSE 0 END),0)
  ) AS Bluedart_Delivery_count

FROM shipments;

CREATE VIEW order_data AS

SELECT *FROM orders
LEFT JOIN payments on payments.order_id = orders.order_id;

SELECT * FROM order_data;











