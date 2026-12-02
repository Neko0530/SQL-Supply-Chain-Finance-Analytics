/* =====================================================================
   PROJECT 3 - SETUP: Global Shipment Delivery & Freight Cost Analysis
   Source  : Supply Chain Shipment Pricing Data - USAID SCMS (Kaggle)
             File: SCMS_Delivery_History_Dataset.csv  (10,324 shipments, 33 columns)
   Target  : MySQL 8.0+   (SET GLOBAL local_infile = 1 before loading)
   Why 2 steps: the raw file mixes numbers and text in the same column
   (e.g. freight = "Freight Included in Commodity Cost"), so we load everything
   as text into a staging table, then clean and convert into the final table.
   ===================================================================== */

CREATE DATABASE IF NOT EXISTS supply_chain_db;
USE supply_chain_db;

-- ---------- Step 1: raw staging table (all text) ----------
DROP TABLE IF EXISTS shipments_raw;
CREATE TABLE shipments_raw (
    id                       VARCHAR(20),
    project_code             VARCHAR(20),
    pq_number                VARCHAR(30),
    po_so_number             VARCHAR(30),
    asn_dn_number            VARCHAR(30),
    country                  VARCHAR(60),
    managed_by               VARCHAR(60),
    fulfill_via              VARCHAR(30),
    vendor_inco_term         VARCHAR(30),
    shipment_mode            VARCHAR(30),
    pq_first_sent_date       VARCHAR(30),
    po_sent_date             VARCHAR(30),
    scheduled_delivery_date  VARCHAR(30),
    delivered_to_client_date VARCHAR(30),
    delivery_recorded_date   VARCHAR(30),
    product_group            VARCHAR(20),
    sub_classification       VARCHAR(50),
    vendor                   VARCHAR(150),
    item_description         VARCHAR(255),
    molecule_test_type       VARCHAR(255),
    brand                    VARCHAR(60),
    dosage                   VARCHAR(60),
    dosage_form              VARCHAR(100),
    unit_of_measure          VARCHAR(20),
    line_item_quantity       VARCHAR(20),
    line_item_value          VARCHAR(30),
    pack_price               VARCHAR(30),
    unit_price               VARCHAR(30),
    manufacturing_site       VARCHAR(150),
    first_line_designation   VARCHAR(10),
    weight_kg                VARCHAR(80),
    freight_cost_usd         VARCHAR(80),
    line_item_insurance_usd  VARCHAR(30)
);

-- The original file uses old Mac line endings ('\r').
-- If your download has Windows endings, change '\r' to '\r\n'.
LOAD DATA LOCAL INFILE 'C:/data/SCMS_Delivery_History_Dataset.csv'   -- change to your path
INTO TABLE shipments_raw
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r'
IGNORE 1 LINES;

-- ---------- Step 2: clean, typed analysis table ----------
DROP TABLE IF EXISTS shipments;
CREATE TABLE shipments (
    shipment_id              INT PRIMARY KEY,
    project_code             VARCHAR(20),
    country                  VARCHAR(60),
    managed_by               VARCHAR(60),
    fulfill_via              VARCHAR(30),     -- 'Direct Drop' or 'From RDC' (regional warehouse)
    vendor_inco_term         VARCHAR(30),
    shipment_mode            VARCHAR(30),     -- Air, Truck, Air Charter, Ocean (NULL if unknown)
    scheduled_delivery_date  DATE,
    delivered_date           DATE,
    delay_days               INT,             -- delivered minus scheduled (negative = early)
    product_group            VARCHAR(20),
    sub_classification       VARCHAR(50),
    vendor                   VARCHAR(150),
    molecule_test_type       VARCHAR(255),
    brand                    VARCHAR(60),
    dosage_form              VARCHAR(100),
    line_item_quantity       INT,
    line_item_value          DECIMAL(14,2),
    pack_price               DECIMAL(10,2),
    unit_price               DECIMAL(10,4),
    manufacturing_site       VARCHAR(150),
    first_line_designation   VARCHAR(10),
    weight_kg                DECIMAL(12,2),   -- NULL when the source holds text instead of a number
    freight_cost_usd         DECIMAL(12,2),   -- NULL when freight is bundled / invoiced separately
    insurance_usd            DECIMAL(12,2)
);

INSERT INTO shipments
SELECT
    CAST(id AS UNSIGNED),
    project_code,
    country,
    managed_by,
    fulfill_via,
    vendor_inco_term,
    NULLIF(shipment_mode, 'N/A'),
    STR_TO_DATE(scheduled_delivery_date,  '%e-%b-%y'),
    STR_TO_DATE(delivered_to_client_date, '%e-%b-%y'),
    DATEDIFF(STR_TO_DATE(delivered_to_client_date, '%e-%b-%y'),
             STR_TO_DATE(scheduled_delivery_date,  '%e-%b-%y')),
    product_group,
    sub_classification,
    vendor,
    molecule_test_type,
    brand,
    dosage_form,
    CAST(line_item_quantity AS UNSIGNED),
    CAST(line_item_value AS DECIMAL(14,2)),
    CAST(pack_price AS DECIMAL(10,2)),
    CAST(unit_price AS DECIMAL(10,4)),
    manufacturing_site,
    first_line_designation,
    CASE WHEN weight_kg        REGEXP '^[0-9]+(\\.[0-9]+)?$' THEN CAST(weight_kg AS DECIMAL(12,2)) END,
    CASE WHEN freight_cost_usd REGEXP '^[0-9]+(\\.[0-9]+)?$' THEN CAST(freight_cost_usd AS DECIMAL(12,2)) END,
    CAST(NULLIF(TRIM(line_item_insurance_usd), '') AS DECIMAL(12,2))
FROM shipments_raw;

-- Quick check: should return 10324
SELECT COUNT(*) AS rows_loaded FROM shipments;
