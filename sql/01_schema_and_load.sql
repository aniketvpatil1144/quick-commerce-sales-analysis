-- Quick-commerce sales analysis: schema and data load (MySQL 8)
-- Sample data: 3 platforms, 6 cities, 12 products, Sep-Nov 2026 (made-up demo data)

CREATE DATABASE IF NOT EXISTS qcommerce;
USE qcommerce;

CREATE TABLE products (
  sku_id        INT PRIMARY KEY,
  product_name  VARCHAR(80)  NOT NULL,
  category      VARCHAR(40)  NOT NULL,
  price         DECIMAL(10,2) NOT NULL,
  brand         VARCHAR(40)
);

CREATE TABLE cities (
  city_id  INT PRIMARY KEY,
  city     VARCHAR(40) NOT NULL,
  region   VARCHAR(20)
);

CREATE TABLE platforms (
  platform_id  INT PRIMARY KEY,
  platform     VARCHAR(40) NOT NULL
);

-- One row per day, platform, city and product
CREATE TABLE orders (
  order_date  DATE        NOT NULL,
  platform    VARCHAR(40) NOT NULL,
  city        VARCHAR(40) NOT NULL,
  sku_id      INT         NOT NULL,
  units       INT         NOT NULL,
  PRIMARY KEY (order_date, platform, city, sku_id),
  FOREIGN KEY (sku_id) REFERENCES products (sku_id)
);

CREATE TABLE ad_spend (
  spend_date  DATE          NOT NULL,
  platform    VARCHAR(40)   NOT NULL,
  ad_spend    DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (spend_date, platform)
);

CREATE TABLE monthly_targets (
  month       CHAR(7)       NOT NULL,   -- 'YYYY-MM'
  platform    VARCHAR(40)   NOT NULL,
  target_gmv  DECIMAL(14,2) NOT NULL,
  PRIMARY KEY (month, platform)
);

CREATE TABLE inventory (
  snapshot_date  DATE NOT NULL,
  sku_id         INT  NOT NULL,
  stock_on_hand  INT  NOT NULL,
  PRIMARY KEY (snapshot_date, sku_id)
);

CREATE TABLE purchase_orders (
  po_id   VARCHAR(20) PRIMARY KEY,
  sku_id  INT         NOT NULL,
  qty     INT         NOT NULL,
  status  VARCHAR(10) NOT NULL
);

-- Load the CSVs (run the client with --local-infile=1 and set the path to your data folder)
LOAD DATA LOCAL INFILE 'data/products.csv'        INTO TABLE products        FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' IGNORE 1 LINES;
LOAD DATA LOCAL INFILE 'data/cities.csv'          INTO TABLE cities          FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' IGNORE 1 LINES;
LOAD DATA LOCAL INFILE 'data/platforms.csv'       INTO TABLE platforms       FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' IGNORE 1 LINES;
LOAD DATA LOCAL INFILE 'data/orders.csv'          INTO TABLE orders          FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' IGNORE 1 LINES;
LOAD DATA LOCAL INFILE 'data/ad_spend.csv'        INTO TABLE ad_spend        FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' IGNORE 1 LINES;
LOAD DATA LOCAL INFILE 'data/monthly_targets.csv' INTO TABLE monthly_targets FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' IGNORE 1 LINES;
LOAD DATA LOCAL INFILE 'data/inventory.csv'       INTO TABLE inventory       FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' IGNORE 1 LINES;
LOAD DATA LOCAL INFILE 'data/purchase_orders.csv' INTO TABLE purchase_orders FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' IGNORE 1 LINES;
