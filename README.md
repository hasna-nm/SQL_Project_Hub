# Global Fashion Retail Data Analysis using MySQL

## 📌 Project Overview

This project focuses on analyzing a Global Fashion Retail dataset using **MySQL**. The main objective is to clean, organize, and analyze retail business data to identify sales trends, customer behavior, product performance, and store performance.

The project involves database creation, data importing, data cleaning, SQL querying, and extracting meaningful business insights to support data-driven decision-making.

## 🎯 Project Objectives

- Design and manage a relational database.
- Import and clean raw retail data.
- Identify and handle missing values and duplicate records.
- Establish relationships between tables using primary and foreign keys.
- Perform SQL queries to analyze retail business performance.
- Extract insights and provide business recommendations.

## 🗄️ Database Structure

The database contains six tables:

| Table Name | Description |
|---|---|
| `customers` | Customer details |
| `stores` | Store information |
| `products` | Product details |
| `employees` | Employee information |
| `discounts` | Discount details |
| `transactions` | Sales transaction records |

**Database Name:** `global_fashion_retail`

The tables are connected using primary keys and foreign keys to maintain relationships and data integrity. The `transactions` table uses a composite primary key consisting of `invoice_id` and `line`.

## 🧹 Data Cleaning

Performed data cleaning and validation across all six tables.

Key activities included:

- Identifying and handling NULL and missing values.
- Checking duplicate records.
- Removing unwanted spaces using `TRIM()`.
- Replacing missing or empty values with appropriate labels such as `Unknown` and `Not Applicable`.
- Validating email addresses and contact details.
- Checking invalid dates and numerical values.
- Validating discount percentages and transaction details.
- Checking primary key and foreign key relationships.
- Standardizing date formats and other inconsistent values.

## 🔍 SQL Concepts Used

**Database Management**
- CREATE DATABASE and USE
- CREATE TABLE
- ALTER TABLE
- SHOW TABLES and DESCRIBE
- Primary Keys and Foreign Keys
- Composite Primary Keys

**Data Import and Cleaning**
- LOAD DATA LOCAL INFILE
- Handling NULL Values
- Identifying Duplicate Records
- UPDATE
- TRIM()
- Data Type and Data Quality Validation

**Basic SQL**
- SELECT and DISTINCT
- WHERE
- ORDER BY
- LIMIT
- Aggregate Functions: COUNT(), SUM(), AVG(), MIN(), MAX()

**Intermediate SQL**
- GROUP BY and HAVING
- INNER JOIN
- LEFT JOIN
- Subqueries
- CASE Statements
- COALESCE()
- UNION ALL

**Advanced SQL**
- Conditional Aggregation
- Date Functions: YEAR(), MONTH(), MONTHNAME(), CURDATE()
- String Functions: TRIM(), STR_TO_DATE()
- Pattern Matching: LIKE and REGEXP

## 📊 Business Analysis

The following business questions were explored using SQL:

1. What are the total revenue, quantity sold, and number of invoices?
2. Which product categories and subcategories generate the highest revenue?
3. Which countries and cities have the highest sales?
4. Who are the top 10 customers based on purchase amount?
5. Which product colors and sizes are most popular?
6. What are the monthly sales trends?
7. How do employees perform in terms of sales?
8. Which payment methods are most commonly used?
9. How are discounts distributed across product categories and subcategories?
10. Is there a relationship between store employee count and sales performance?

## 💡 Key Findings

- The dataset contains 35 stores across different countries.
- Only three stores showed sales in the analyzed transaction data: New York, Los Angeles, and Chicago.
- These three stores generated a combined revenue of **$49,082,348.98 USD**.
- New York contributed approximately 45.8% of the combined revenue.
- Los Angeles contributed approximately 43.6%.
- Chicago contributed approximately 10.5%.
- New York and Los Angeles generated the majority of the sales among these three stores.

## 💼 Business Recommendations

- Investigate why the remaining stores have no recorded sales in the analyzed data.
- Study the sales strategies of New York and Los Angeles to identify successful practices.
- Explore opportunities to improve sales performance in Chicago.
- Review employee allocation based on store performance.
- Monitor monthly sales trends to support better business planning.
- Improve product and inventory strategies based on popular colors, sizes, and categories.
- Focus on customer retention and effective discount strategies.
- Monitor payment method preferences to improve customer convenience.

## 🛠️ Tools and Technologies

- **Database:** MySQL
- **SQL Environment:** MySQL Workbench
- **Dataset:** Global Fashion Retail Stores Dataset – Kaggle

## 📚 Dataset Source
Dataset: Global Fashion Retail Stores Dataset (Kaggle)

## 👩‍💻 Author

**Hasna NM**

---

*This project helped me strengthen my SQL skills through practical database management, data cleaning, querying, and business analysis.*
