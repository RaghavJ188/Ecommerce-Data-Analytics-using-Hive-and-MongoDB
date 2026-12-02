# E-Commerce Data Analytics Using Hive and MongoDB

## Project Overview
This project focuses on analyzing e-commerce data using Apache Hive and MongoDB. It uses customer, product, and order datasets to perform data storage and analytical operations.

## Technologies Used
- Apache Hive
- MongoDB
- MongoDB Compass
- Docker
- SQL
- CSV

## Dataset
The project contains three datasets:

- **Customers:** Customer ID, name, city, and age.
- **Products:** Product ID, product name, category, and price.
- **Orders:** Order ID, customer ID, product ID, quantity, date, and status.

## Project Features
- Store customer, product, and order data in MongoDB.
- Create structured tables using Apache Hive.
- Calculate total revenue.
- Identify best-selling products.
- Analyze revenue by product category.
- Analyze monthly revenue.
- Identify highest-spending customers.
- Calculate Average Order Value (AOV).

## Project Structure
```text
ecommerce-data-analytics/
├── dataset/
├── mongodb/
├── hive/
├── results/
├── screenshots/
├── README.md
└── .gitignore
```

## How to Run

### MongoDB
1. Start MongoDB Server.
2. Open MongoDB Compass.
3. Connect using `mongodb://localhost:27017`.
4. Create the `ecommerce_db` database.
5. Import the CSV files into their respective collections.

### Apache Hive
1. Start the Hive Docker container.
2. Connect using Beeline.
3. Execute `hive/create_tables.hql`.
4. Load the CSV datasets into the Hive tables.
5. Execute the queries in `hive/analytics_queries.hql`.

## Expected Outcomes
The project demonstrates how e-commerce data can be stored, organized, and analyzed to generate useful business insights.
