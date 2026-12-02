
USE ecommerce_db;

-- 1. Total Revenue
SELECT SUM(o.quantity * p.price) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE o.status = 'Delivered';

-- 2. Best-Selling Products
SELECT p.product_name, SUM(o.quantity) AS total_sold
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY p.product_name
ORDER BY total_sold DESC;

-- 3. Revenue by Category
SELECT p.category, SUM(o.quantity * p.price) AS category_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY p.category
ORDER BY category_revenue DESC;

-- 4. Monthly Revenue
SELECT SUBSTR(o.order_date, 1, 7) AS sales_month,
       SUM(o.quantity * p.price) AS monthly_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY SUBSTR(o.order_date, 1, 7)
ORDER BY sales_month;

-- 5. Highest-Spending Customers
SELECT c.name, c.city,
       SUM(o.quantity * p.price) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY c.name, c.city
ORDER BY total_spent DESC;

-- 6. Average Order Value
SELECT AVG(order_amount) AS average_order_value
FROM (
    SELECT o.order_id,
           SUM(o.quantity * p.price) AS order_amount
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
    WHERE o.status = 'Delivered'
    GROUP BY o.order_id
) order_summary;
