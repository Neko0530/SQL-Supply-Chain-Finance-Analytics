/* =====================================================================
   PROJECT 1 - SETUP: Supply Chain Delivery Performance & Profitability
   Source  : DataCo Smart Supply Chain for Big Data Analysis (Kaggle)
             File: DataCoSupplyChainDataset.csv  (180,519 rows, 53 columns)
   Target  : MySQL 8.0+
   Note    : Enable local file loading first:
               SET GLOBAL local_infile = 1
             and connect with --local-infile=1 (or enable it in Workbench:
             Connection > Advanced > Others: OPT_LOCAL_INFILE=1)
   ===================================================================== */

CREATE DATABASE IF NOT EXISTS supply_chain_db;
USE supply_chain_db;

DROP TABLE IF EXISTS supply_chain_orders;

-- Only the columns needed for analysis are kept.
-- Personal data (names, emails, passwords, street) is deliberately NOT loaded.
CREATE TABLE supply_chain_orders (
    order_item_id             INT PRIMARY KEY,
    order_id                  INT,
    order_date                DATETIME,
    shipping_date             DATETIME,
    payment_type              VARCHAR(20),
    days_shipping_real        INT,
    days_shipping_scheduled   INT,
    delivery_status           VARCHAR(30),
    late_delivery_risk        INT,
    shipping_mode             VARCHAR(20),
    order_status              VARCHAR(30),
    customer_id               INT,
    customer_segment          VARCHAR(20),
    customer_country          VARCHAR(50),
    customer_state            VARCHAR(50),
    market                    VARCHAR(20),
    order_region              VARCHAR(50),
    order_country             VARCHAR(60),
    order_state               VARCHAR(60),
    order_city                VARCHAR(60),
    department_name           VARCHAR(50),
    category_name             VARCHAR(50),
    product_name              VARCHAR(100),
    product_price             DECIMAL(10,2),
    order_item_quantity       INT,
    order_item_product_price  DECIMAL(10,2),
    order_item_discount       DECIMAL(10,2),
    order_item_discount_rate  DECIMAL(5,4),
    sales                     DECIMAL(12,2),
    order_item_total          DECIMAL(12,2),
    order_item_profit_ratio   DECIMAL(8,4),
    order_profit              DECIMAL(12,2)
);

-- Load the CSV straight into the clean table.
-- Columns we do not need go into @dummy variables, dates are converted on the way in.
LOAD DATA LOCAL INFILE 'C:/data/DataCoSupplyChainDataset.csv'   -- change to your path
INTO TABLE supply_chain_orders
CHARACTER SET latin1
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(payment_type, days_shipping_real, days_shipping_scheduled, @benefit_per_order,
 @sales_per_customer, delivery_status, late_delivery_risk, @category_id, category_name,
 @customer_city, customer_country, @customer_email, @customer_fname, customer_id,
 @customer_lname, @customer_password, customer_segment, customer_state, @customer_street,
 @customer_zipcode, @department_id, department_name, @latitude, @longitude, market,
 order_city, order_country, @order_customer_id, @order_date, order_id,
 @order_item_cardprod_id, order_item_discount, order_item_discount_rate, order_item_id,
 order_item_product_price, order_item_profit_ratio, order_item_quantity, sales,
 order_item_total, order_profit, order_region, order_state, order_status, @order_zipcode,
 @product_card_id, @product_category_id, @product_description, @product_image,
 product_name, product_price, @product_status, @shipping_date, shipping_mode)
SET order_date    = STR_TO_DATE(@order_date,    '%m/%d/%Y %H:%i'),
    shipping_date = STR_TO_DATE(@shipping_date, '%m/%d/%Y %H:%i');

-- Quick check: should return 180519
SELECT COUNT(*) AS rows_loaded FROM supply_chain_orders;
