/* =====================================================================
   PROJECT 2 - SETUP: Supplier, Inventory & Logistics Cost Analysis
   Source  : Supply Chain Analysis - Fashion & Beauty start-up (Kaggle)
             File: supply_chain_data.csv  (100 SKUs, 24 columns)
   Target  : MySQL 8.0+   (SET GLOBAL local_infile = 1 before loading)
   ===================================================================== */

CREATE DATABASE IF NOT EXISTS supply_chain_db;
USE supply_chain_db;

DROP TABLE IF EXISTS supply_chain_products;

CREATE TABLE supply_chain_products (
    product_type                  VARCHAR(20),
    sku                           VARCHAR(10) PRIMARY KEY,
    price                         DECIMAL(10,2),
    availability                  INT,
    products_sold                 INT,
    revenue_generated             DECIMAL(12,2),
    customer_demographics         VARCHAR(20),
    stock_level                   INT,
    lead_time_days                INT,
    order_quantity                INT,
    shipping_time_days            INT,
    shipping_carrier              VARCHAR(20),
    shipping_cost                 DECIMAL(10,2),
    supplier_name                 VARCHAR(20),
    supplier_location             VARCHAR(30),
    supplier_lead_time_days       INT,            -- the "Lead time" column in the CSV
    production_volume             INT,
    manufacturing_lead_time_days  INT,
    manufacturing_cost            DECIMAL(10,2),
    inspection_result             VARCHAR(10),
    defect_rate                   DECIMAL(8,4),   -- percentage, e.g. 2.15 = 2.15%
    transport_mode                VARCHAR(10),
    route                         VARCHAR(10),
    transport_cost                DECIMAL(12,2)   -- the "Costs" column in the CSV
);

-- Column list follows the Kaggle file order (24 columns).
-- If your copy has only 23 columns (no "Lead time" after "Location"), delete supplier_lead_time_days from the list.
LOAD DATA LOCAL INFILE 'C:/data/supply_chain_data.csv'   -- change to your path
INTO TABLE supply_chain_products
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(product_type, sku, price, availability, products_sold, revenue_generated, customer_demographics,
 stock_level, lead_time_days, order_quantity, shipping_time_days, shipping_carrier, shipping_cost,
 supplier_name, supplier_location, supplier_lead_time_days, production_volume,
 manufacturing_lead_time_days, manufacturing_cost, inspection_result, defect_rate,
 transport_mode, route, transport_cost);

-- Quick check: should return 100
SELECT COUNT(*) AS rows_loaded FROM supply_chain_products;
