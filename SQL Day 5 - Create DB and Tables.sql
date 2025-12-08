DROP TABLE IF EXISTS ForecastDetail CASCADE;
DROP TABLE IF EXISTS Where_Consumed CASCADE;
DROP SEQUENCE IF EXISTS forecast_basekey_seq;


CREATE TABLE ForecastDetail(
    ID SERIAL PRIMARY KEY,
    Basekey VARCHAR(255) UNIQUE NOT NULL,
    Part VARCHAR(255) NOT NULL,
    site VARCHAR(255) NOT NULL,
    fc_date DATE NOT NULL,
    quantity INT NOT NULL(quantity > 0)
);

CREATE TABLE Where_Consumed(
    WC_ID SERIAL PRIMARY KEY,
    FD_ID INT NOT NULL REFERENCES ForecastDetail(ID),
    Parentpart VARCHAR(255) NOT NULL,
    Parentorder INT NOT NULL,
    Quantity_con INT NOT NULL
);

-- SEQUENCE FOR CUSTOM BASEKEY GENERATOR
CREATE SEQUENCE forecast_basekey_seq;

ALTER TABLE ForecastDetail
ALTER COLUMN Basekey SET DEFAULT
    'FCD-' ||
    to_char(current_date, 'YYYYMMDD') || '-' ||
    lpad(nextval('forecast_basekey_seq')::text, 6, '0');

-- INSERT DATA (AUTOMATIC BASEKEY)
INSERT INTO ForecastDetail (Part, site, fc_date, quantity)
VALUES 
('BRK-4332', 'PUNE', '2025-01-13', 250),
('BRK-4333', 'CHENNAI', '2025-01-14', 350),
('BRK-4334', 'MUMBAI', '2025-01-18', 450),
('BRK-4335', 'BANGALORE', '2025-01-12', 340),
('BRK-4336', 'MP', '2025-01-30', 920),
('BRK-433278', 'MANGALORE', '2025-01-11', 1250);


INSERT INTO Where_Consumed (FD_ID, Parentpart, Parentorder, Quantity_con)
VALUES 

(1, 'WHEEL-HUB', 10, 50),
(2, 'DOOR', 20, 400),
(3, 'WINDOW', 30, 60),
(4, 'SEAT', 40, 450),
(5, 'SEAT-COVER', 80, 230);


UPDATE ForecastDetail
SET quantity = 500
WHERE ID = 1;

UPDATE ForecastDetail
SET 
    site = 'CHENNAI',
    quantity = 300
WHERE ID = 3;

DELETE FROM Where_Consumed
WHERE fd_id = 2;

-- now safe to delete the parent
DELETE FROM ForecastDetail
WHERE ID = 2;

-- your other delete
DELETE FROM Where_Consumed
WHERE fd_id = 4;

ALTER TABLE ForecastDetail
ADD COLUMN description TEXT;

ALTER TABLE forecastdetail
ADD COLUMN fc_date SET DEFAULT current_date;

ALTER TABLE ForecastDetail
DROP COLUMN IF EXISTS description;

ALTER TABLE ForecastDetail
ADD CONSTRAINT quantitycheck CHECK (quantity >0);




