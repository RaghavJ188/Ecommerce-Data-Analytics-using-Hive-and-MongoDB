
-- Select the project database
CREATE DATABASE IF NOT EXISTS ecommerce_db;

USE ecommerce_db;

-- Create customers table
CREATE TABLE IF NOT EXISTS customers (
    customer_id STRING,
    name STRING,
    city STRING,
    age INT
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
TBLPROPERTIES ("skip.header.line.count"="1");

-- Create products table
CREATE TABLE IF NOT EXISTS products (
    product_id STRING,
    product_name STRING,
    category STRING,
    price DOUBLE
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
TBLPROPERTIES ("skip.header.line.count"="1");

-- Create orders table
CREATE TABLE IF NOT EXISTS orders (
    order_id STRING,
    customer_id STRING,
    product_id STRING,
    quantity INT,
    order_date STRING,
    status STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
TBLPROPERTIES ("skip.header.line.count"="1");
