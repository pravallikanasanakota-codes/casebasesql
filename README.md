#  Case-Based SQL Analytics (Business Scenario)

## Project Overview

This project simulates a real-world sales system using SQL. 
The objective is to analyze transactional data and generate business insights such as top-selling products, revenue trends, high-value customers, and inactive customers.

This task demonstrates how SQL is used in business analytics for data-driven decision making.

------------------------------------------------------------

## Tools Used

- MySQL 8+
- SQL (DDL, DML, Joins, Aggregations, Indexing)
- GitHub for project submission

------------------------------------------------------------

## Database Structure

The project contains three tables:

1. customers
   - customer_id (Primary Key)
   - name
   - email
   - city
   - signup_date

2. products
   - product_id (Primary Key)
   - product_name
   - category
   - price

3. orders
   - order_id (Primary Key)
   - customer_id (Foreign Key)
   - product_id (Foreign Key)
   - order_date
   - quantity
   - total_amount

The tables are connected using foreign key relationships.

------------------------------------------------------------

## Business Analytics Queries Performed

1. Top-Selling Products
   - Used GROUP BY and SUM() to calculate total quantity sold for each product.

2. Monthly Revenue Trend
   - Calculated month-wise revenue using SUM(total_amount).

3. Inactive Customers
   - Used LEFT JOIN to find customers who have not placed any orders.

4. High-Value Customers
   - Identified customers whose total spending is greater than 50,000 using HAVING clause.

5. Query Optimization
   - Created indexes on order_date and customer_id to improve performance.

------------------------------------------------------------

## Key Insights

- Electronics category generates the highest revenue.
- Revenue shows growth in later months.
- A small number of customers contribute significantly to total revenue.
- Inactive customers can be targeted for marketing campaigns.

------------------------------------------------------------

## Concepts Applied

- CREATE DATABASE
- CREATE TABLE
- INSERT INTO
- INNER JOIN
- LEFT JOIN
- GROUP BY
- HAVING
- Aggregate Functions (SUM)
- Indexing

------------------------------------------------------------

## Final Outcome

This project demonstrates practical usage of SQL in solving real business problems. 
It shows how analytical queries can help management understand revenue patterns, customer behavior, and business performance.

------------------------------------------------------------

## Repository Structure

Task16-Case-Based-SQL-Analytics
│
├── sales_analytics.sql
├── screenshots/
│   ├── top_products.png
│   ├── revenue_trend.png
└── README.md
