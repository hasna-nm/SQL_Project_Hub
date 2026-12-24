
-- ============================================
-- GLOBAL FASHION RETAIL SQL PROJECT
-- ============================================

-- STEP 1: CREATE DATABASE

CREATE DATABASE global_fashion_retail;

USE global_fashion_retail;


-- ============================================
-- STEP 2: CUSTOMERS TABLE
-- ============================================

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(150),
    email VARCHAR(150),
    telephone VARCHAR(30),
    city VARCHAR(100),
    country VARCHAR(100),
    gender VARCHAR(20),
    date_of_birth DATE,
    job_title VARCHAR(150)
);


-- ============================================
-- STEP 3: STORES TABLE
-- ============================================

CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    country VARCHAR(100),
    city VARCHAR(100),
    store_name VARCHAR(150),
    number_of_employees INT,
    zip_code VARCHAR(20),
    latitude DECIMAL(10,7),
    longitude DECIMAL(10,7)
);


-- ============================================
-- STEP 4: PRODUCTS TABLE
-- ============================================

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    category VARCHAR(100),
    sub_category VARCHAR(100),
    product_name VARCHAR(255),
    description TEXT,
    color VARCHAR(100),
    size VARCHAR(30),
    production_cost DECIMAL(12,2),
    price DECIMAL(12,2)
);


-- ============================================
-- STEP 5: EMPLOYEES TABLE
-- ============================================

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    store_id INT,
    name VARCHAR(150),
    position VARCHAR(100),

    CONSTRAINT fk_employee_store
    FOREIGN KEY (store_id)
    REFERENCES stores(store_id)
);


-- ============================================
-- STEP 6: DISCOUNTS TABLE
-- ============================================

CREATE TABLE discounts (
    start_date DATE,
    end_date DATE,
    discount DECIMAL(5,2),
    description VARCHAR(255),
    category VARCHAR(100),
    sub_category VARCHAR(100)
);

-- ============================================
-- STEP 7: TRANSACTIONS TABLE
-- ============================================


CREATE TABLE transactions (
    invoice_id VARCHAR(100),
    line INT,
    customer_id INT,
    product_id INT,
    size VARCHAR(30),
    color VARCHAR(100),
    unit_price DECIMAL(12,2),
    quantity INT,
    transaction_date DATETIME,
    discount DECIMAL(5,2),
    line_total DECIMAL(12,2),
    store_id INT,
    employee_id INT,
    currency VARCHAR(10),
    currency_symbol VARCHAR(10),
    sku VARCHAR(100),
    transaction_type VARCHAR(50),
    payment_method VARCHAR(50),
    invoice_total DECIMAL(12,2),

    PRIMARY KEY (invoice_id, line),

    CONSTRAINT fk_transaction_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT fk_transaction_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id),

    CONSTRAINT fk_transaction_store
        FOREIGN KEY (store_id)
        REFERENCES stores(store_id),

    CONSTRAINT fk_transaction_employee
        FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);


-- ============================================
-- STEP 8: DISPLAY ALL TABLES
-- ============================================

SHOW TABLES;


-- ============================================
-- STEP 9: CHECK TABLE STRUCTURES
-- ============================================

DESC customers;
DESC stores;
DESC products;
DESC employees;
DESC discounts;
DESC transactions;


-- ============================================
-- STEP 10: CHECK FOREIGN KEY RELATIONSHIPS
-- ============================================

SHOW CREATE TABLE transactions;

SHOW CREATE TABLE employees;
SHOW GLOBAL VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
SHOW SESSION VARIABLES LIKE 'local_infile';
USE global_fashion_retail;

LOAD DATA LOCAL INFILE 'C:/Users/hasna/Downloads/archive (6)/customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    customer_id,
    name,
    email,
    telephone,
    city,
    country,
    gender,
    @dob,
    @job_title
)
SET
    date_of_birth = NULLIF(@dob, ''),
    job_title = NULLIF(@job_title, '');
SELECT *FROM customers;
LOAD DATA LOCAL INFILE 'C:/Users/hasna/Downloads/archive (6)/products.csv'
INTO TABLE products
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    product_id,
    category,
    sub_category,
    description_pt,
    description_de,
    description_fr,
    description_es,
    description_en,
    description_zh,
    @color,
    sizes,
    production_cost
)
SET color = NULLIF(@color, '');
USE global_fashion_retail;

ALTER TABLE products
DROP COLUMN product_name,
DROP COLUMN description,
DROP COLUMN price;

ALTER TABLE products
DROP COLUMN size;

ALTER TABLE products
ADD COLUMN description_pt TEXT,
ADD COLUMN description_de TEXT,
ADD COLUMN description_fr TEXT,
ADD COLUMN description_es TEXT,
ADD COLUMN description_en TEXT,
ADD COLUMN description_zh TEXT,
ADD COLUMN sizes VARCHAR(100);

USE global_fashion_retail;

LOAD DATA LOCAL INFILE 'C:/Users/hasna/Downloads/archive (6)/stores.csv'
INTO TABLE stores
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    store_id,
    country,
    city,
    store_name,
    number_of_employees,
    zip_code,
    latitude,
    longitude
);
SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
LOAD DATA LOCAL INFILE
'C:/Users/hasna/Downloads/archive (6)/employees.csv'
INTO TABLE employees
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    employee_id,
    store_id,
    name,
    position
);

LOAD DATA LOCAL INFILE 'C:/Users/hasna/Downloads/archive (6)/transactions.csv'
INTO TABLE transactions
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    invoice_id,
    line,
    customer_id,
    product_id,
    size,
    color,
    unit_price,
    quantity,
    @transaction_date,
    discount,
    line_total,
    store_id,
    employee_id,
    currency,
    currency_symbol,
    sku,
    transaction_type,
    payment_method,
    invoice_total
)
SET transaction_date =
    STR_TO_DATE(@transaction_d
    ate, '%Y-%m-%d %H:%i:%s');
    
SELECT COUNT(*) AS total_records
FROM transactions;

LOAD DATA LOCAL INFILE
'C:/Users/hasna/Downloads/archive (6)/transactions.csv'
INTO TABLE transactions
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    invoice_id,
    line,
    customer_id,
    product_id,
    size,
    color,
    unit_price,
    quantity,
    @transaction_date,
    discount,
    line_total,
    store_id,
    employee_id,
    currency,
    currency_symbol,
    sku,
    transaction_type,
    payment_method,
    invoice_total
)
SET transaction_date =
    STR_TO_DATE(@transaction_date, '%Y-%m-%d %H:%i:%s');
    
SELECT *FROM transactions;
SELECT *FROM customers;
select *from employees;
select *from stores;
select *from products;
select *from discounts;
SHOW TABLES;
DESCRIBE customers;
DESCRIBE stores;
DESCRIBE products;
DESCRIBE employees;
DESCRIBE discounts;
DESCRIBE transactions;
#product cleaning 
SELECT
    COUNT(*) AS total_records,
    SUM(product_id IS NULL) AS missing_product_id,
    SUM(category IS NULL) AS missing_category,
    SUM(sub_category IS NULL) AS missing_sub_category,
    SUM(description_pt IS NULL) AS missing_description_pt,
    SUM(description_de IS NULL) AS missing_description_de,
    SUM(description_fr IS NULL) AS missing_description_fr,
    SUM(description_es IS NULL) AS missing_description_es,
    SUM(description_en IS NULL) AS missing_description_en,
    SUM(description_zh IS NULL) AS missing_description_zh,
    SUM(color IS NULL) AS missing_color,
    SUM(sizes IS NULL) AS missing_sizes,
    SUM(production_cost IS NULL) AS missing_production_cost
FROM products;
SELECT
    COUNT(*) AS total_products,
    SUM(color IS NULL) AS missing_colors,
    ROUND(
        SUM(color IS NULL) * 100.0 / COUNT(*), 2
    ) AS missing_percentage
FROM products;
SELECT
    color,
    COUNT(*) AS total_products
FROM products
GROUP BY color
ORDER BY total_products DESC;
SELECT
    COALESCE(color, 'Unknown') AS product_color,
    COUNT(*) AS total_products
FROM products
GROUP BY COALESCE(color, 'Unknown')
ORDER BY total_products DESC;
SHOW INDEX FROM products;
UPDATE products
SET color = 'Unknown'WHERE color IS NULL;
SET SQL_SAFE_UPDATES = 0;
SELECT
    COUNT(*) AS total_products,
    SUM(category IS NULL) AS missing_category,
    SUM(sub_category IS NULL) AS missing_sub_category,
    SUM(production_cost IS NULL) AS missing_production_cost
FROM products;
SELECT
    SUM(category = '') AS empty_category,
    SUM(sub_category = '') AS empty_sub_category
FROM products;
SELECT
    product_id,
    COUNT(*) AS duplicate_count
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;
SELECT *
FROM products
WHERE production_cost <= 0;
SELECT
    category,
    sub_category,
    description_en,
    color,
    sizes,
    COUNT(*) AS duplicate_count
FROM products
GROUP BY
    category,
    sub_category,
    description_en,
    color,
    sizes
HAVING COUNT(*) > 1;
SELECT COUNT(*) AS duplicate_groups
FROM (
    SELECT
        category,
        sub_category,
        description_en,
        color,
        sizes
    FROM products
    GROUP BY
        category,
        sub_category,
        description_en,
        color,
        sizes
    HAVING COUNT(*) > 1
) AS duplicates;
SELECT COUNT(*) AS empty_sizes
FROM products
WHERE sizes = '';
SELECT
    category,
    sub_category,
    COUNT(*) AS empty_size_count
FROM products
WHERE sizes = ''
GROUP BY category, sub_category
ORDER BY empty_size_count DESC;
UPDATE products
SET sizes = 'Not Applicable'
WHERE sizes = '';
SELECT COUNT(*) AS remaining_empty_sizes
FROM products
WHERE sizes = '';
SELECT COUNT(*) AS empty_english_descriptions
FROM products
WHERE description_en = '';
SELECT COUNT(*) AS whitespace_descriptions
FROM products
WHERE TRIM(description_en) = '';

#customer table cleaning
SELECT COUNT(*) AS total_customers
FROM customers;
SELECT
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(name IS NULL) AS missing_name,
    SUM(email IS NULL) AS missing_email,
    SUM(telephone IS NULL) AS missing_telephone,
    SUM(city IS NULL) AS missing_city,
    SUM(country IS NULL) AS missing_country,
    SUM(gender IS NULL) AS missing_gender,
    SUM(date_of_birth IS NULL) AS missing_dob,
    SUM(job_title IS NULL) AS missing_job_title
FROM customers;
SELECT COUNT(*) AS missing_job_titles
FROM customers
WHERE job_title IS NULL;
SET SQL_SAFE_UPDATES = 0;

UPDATE customers
SET job_title = 'Unknown'
WHERE job_title IS NULL;
SELECT COUNT(*) AS remaining_missing_job_titles
FROM customers
WHERE job_title IS NULL;
SELECT COUNT(*) AS empty_names
FROM customers
WHERE name = '';
SELECT COUNT(*) AS empty_emails
FROM customers
WHERE email = '';
SELECT COUNT(*) AS empty_telephones
FROM customers
WHERE telephone = '';
SELECT COUNT(*) AS empty_cities
FROM customers
WHERE city = '';
SELECT COUNT(*) AS empty_countries
FROM customers
WHERE country = '';
SELECT COUNT(*) AS empty_gender
FROM customers
WHERE gender = '';
SELECT COUNT(*) AS empty_job_titles
FROM customers
WHERE job_title = '';
SELECT
    customer_id,
    COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;
SELECT
    SUM(name <> TRIM(name)) AS name_extra_spaces,
    SUM(email <> TRIM(email)) AS email_extra_spaces,
    SUM(telephone <> TRIM(telephone)) AS telephone_extra_spaces,
    SUM(city <> TRIM(city)) AS city_extra_spaces,
    SUM(country <> TRIM(country)) AS country_extra_spaces,
    SUM(gender <> TRIM(gender)) AS gender_extra_spaces,
    SUM(job_title <> TRIM(job_title)) AS job_title_extra_spaces
FROM customers;
SELECT COUNT(*) AS invalid_emails
FROM customers
WHERE email IS NOT NULL
AND email NOT LIKE '%_@_%._%';
SELECT COUNT(*) AS future_dob
FROM customers
WHERE date_of_birth > CURDATE();
SELECT
    email,
    COUNT(*) AS duplicate_count
FROM customers
WHERE email IS NOT NULL
GROUP BY email
HAVING COUNT(*) > 1;
SELECT COUNT(*) AS invalid_dob
FROM customers
WHERE date_of_birth > CURDATE();
SELECT
    SUM(gender IS NOT NULL AND gender NOT IN ('Male', 'Female', 'Other')) AS invalid_gender,
    SUM(email IS NOT NULL AND email <> '' AND email NOT LIKE '%_@_%._%') AS invalid_email
FROM customers;
SELECT
    gender,
    COUNT(*) AS total_customers
FROM customers
GROUP BY gender
ORDER BY total_customers DESC;
SELECT *
FROM customers
WHERE gender = 'D';
SET SQL_SAFE_UPDATES = 0;

UPDATE customers
SET gender = 'Other'
WHERE gender = 'D';

SELECT COUNT(*) AS invalid_telephone
FROM customers
WHERE telephone IS NOT NULL
AND telephone <> ''
AND telephone NOT REGEXP '^[0-9+(). /-]+$';
SELECT telephone,country
FROM customers
WHERE telephone IS NOT NULL
AND telephone <> ''
AND telephone NOT REGEXP '^[0-9+(). /-]+$'
LIMIT 20;
#transaction table cleaning
SELECT
    COUNT(*) AS total_records,
    SUM(invoice_id IS NULL) AS missing_invoice_id,
    SUM(line IS NULL) AS missing_line,
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(product_id IS NULL) AS missing_product_id,
    SUM(size IS NULL) AS missing_size,
    SUM(color IS NULL) AS missing_color,
    SUM(unit_price IS NULL) AS missing_unit_price,
    SUM(quantity IS NULL) AS missing_quantity,
    SUM(transaction_date IS NULL) AS missing_transaction_date,
    SUM(discount IS NULL) AS missing_discount,
    SUM(line_total IS NULL) AS missing_line_total,
    SUM(store_id IS NULL) AS missing_store_id,
    SUM(employee_id IS NULL) AS missing_employee_id,
    SUM(currency IS NULL) AS missing_currency,
    SUM(currency_symbol IS NULL) AS missing_currency_symbol,
    SUM(sku IS NULL) AS missing_sku,
    SUM(transaction_type IS NULL) AS missing_transaction_type,
    SUM(payment_method IS NULL) AS missing_payment_method,
    SUM(invoice_total IS NULL) AS missing_invoice_total
FROM transactions;
SELECT COUNT(*) AS missing_transaction_dates
FROM transactions
WHERE transaction_date IS NULL;
select *from transactions;
LOAD DATA LOCAL INFILE 'C:/Users/hasna/Downloads/archive (6)/transactions.csv'
INTO TABLE transactions
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    invoice_id,
    line,
    customer_id,
    product_id,
    size,
    color,
    unit_price,
    quantity,
    @transaction_date,
    discount,
    line_total,
    store_id,
    employee_id,
    currency,
    currency_symbol,
    sku,
    transaction_type,
    payment_method,
    invoice_total
)
SET transaction_date =
    STR_TO_DATE(
        TRIM(@transaction_date),
        '%d-%m-%Y %H:%i'
    );
 -- 8. Check invalid numerical values
SELECT
    COUNT(*) AS invalid_numeric_records
FROM transactions
WHERE unit_price <= 0
   OR quantity <= 0
   OR line_total < 0
   OR invoice_total < 0;


-- 9. Check discount values
SELECT
    MIN(discount) AS minimum_discount,
    MAX(discount) AS maximum_discount,
    SUM(discount < 0) AS negative_discounts
FROM transactions;


-- 10. Check payment methods
SELECT
    payment_method,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY payment_method
ORDER BY total_transactions DESC;


-- 11. Check transaction types
SELECT
    transaction_type,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY transaction_type
ORDER BY total_transactions DESC;
SELECT
    SUM(unit_price <= 0) AS invalid_unit_price,
    SUM(quantity <= 0) AS invalid_quantity,
    SUM(line_total < 0) AS negative_line_total,
    SUM(invoice_total < 0) AS negative_invoice_total
FROM transactions;
SELECT
    transaction_type,
    COUNT(*) AS total_records,
    SUM(line_total < 0) AS negative_line_totals,
    SUM(invoice_total < 0) AS negative_invoice_totals
FROM transactions
GROUP BY transaction_type
ORDER BY total_records DESC;
SELECT
    SUM(TRIM(size) = '') AS empty_size,
    SUM(TRIM(color) = '') AS empty_color,
    SUM(TRIM(currency) = '') AS empty_currency,
    SUM(TRIM(currency_symbol) = '') AS empty_currency_symbol,
    SUM(TRIM(sku) = '') AS empty_sku,
    SUM(TRIM(transaction_type) = '') AS empty_transaction_type,
    SUM(TRIM(payment_method) = '') AS empty_payment_method
FROM transactions;
SELECT
    transaction_type,
    COUNT(*) AS total_records,
    SUM(TRIM(size) = '') AS empty_size,
    SUM(TRIM(color) = '') AS empty_color
FROM transactions
GROUP BY transaction_type;
UPDATE transactions
SET size = 'Not Applicable'
WHERE size IS NOT NULL
AND TRIM(size) = '';

UPDATE transactions
SET color = 'Unknown'
WHERE color IS NOT NULL
AND TRIM(color) = '';
SELECT
    MIN(transaction_date) AS first_transaction_date,
    MAX(transaction_date) AS last_transaction_date,
    COUNT(*) AS total_records,
    COUNT(transaction_date) AS valid_dates,
    SUM(transaction_date IS NULL) AS missing_dates
FROM transactions;
ALTER TABLE transactions
MODIFY COLUMN transaction_date DATE;

#cleaning discount
DESCRIBE discounts;
SELECT
    COUNT(*) AS total_records,
    SUM(start_date IS NULL) AS missing_start_date,
    SUM(end_date IS NULL) AS missing_end_date,
    SUM(discount IS NULL) AS missing_discount,
    SUM(description IS NULL) AS missing_description,
    SUM(category IS NULL) AS missing_category,
    SUM(sub_category IS NULL) AS missing_sub_category
FROM discounts;
SELECT
    start_date,
    end_date,
    discount,
    description,
    category,
    sub_category,
    COUNT(*) AS duplicate_count
FROM discounts
GROUP BY
    start_date,
    end_date,
    discount,
    description,
    category,
    sub_category
HAVING COUNT(*) > 1;
SELECT *
FROM discounts
WHERE discount < 0
   OR discount > 1
   OR start_date > end_date
   OR start_date IS NULL
   OR end_date IS NULL;
   SELECT *
FROM discounts
WHERE description <> TRIM(description)
   OR category <> TRIM(category)
   OR sub_category <> TRIM(sub_category);
   SELECT
    SUM(TRIM(description) = '') AS empty_description,
    SUM(TRIM(category) = '') AS empty_category,
    SUM(TRIM(sub_category) = '') AS empty_sub_category
FROM discounts;
UPDATE discounts
SET category = 'Unknown'
WHERE TRIM(category) = '';
set sql_safe_updates=0;
UPDATE discounts
SET sub_category = 'Unknown'
WHERE TRIM(sub_category) = '';
SELECT
    SUM(TRIM(category) = '') AS remaining_empty_category,
    SUM(TRIM(sub_category) = '') AS remaining_empty_sub_category
FROM discounts;

#cleaning stores
DESCRIBE stores;
SELECT
    COUNT(*) AS total_records,
    SUM(country IS NULL) AS missing_country,
    SUM(city IS NULL) AS missing_city,
    SUM(store_name IS NULL) AS missing_store_name,
    SUM(number_of_employees IS NULL) AS missing_employees,
    SUM(zip_code IS NULL) AS missing_zip_code,
    SUM(latitude IS NULL) AS missing_latitude,
    SUM(longitude IS NULL) AS missing_longitude
FROM stores;
SELECT
    store_id,
    country,
    city,
    store_name,
    number_of_employees,
    zip_code,
    latitude,
    longitude,
    COUNT(*) AS duplicate_count
FROM stores
GROUP BY
    store_id, country, city, store_name,
    number_of_employees, zip_code, latitude, longitude
HAVING COUNT(*) > 1;
SELECT *
FROM stores
WHERE number_of_employees < 0
   OR latitude NOT BETWEEN -90 AND 90
   OR longitude NOT BETWEEN -180 AND 180
   OR (latitude IS NULL AND longitude IS NOT NULL)
   OR (latitude IS NOT NULL AND longitude IS NULL);
   SELECT *
FROM stores
WHERE country <> TRIM(country)
   OR city <> TRIM(city)
   OR store_name <> TRIM(store_name)
   OR zip_code <> TRIM(zip_code);
   SELECT
    SUM(TRIM(country) = '') AS empty_country,
    SUM(TRIM(city) = '') AS empty_city,
    SUM(TRIM(store_name) = '') AS empty_store_name,
    SUM(TRIM(zip_code) = '') AS empty_zip_code
FROM stores;
#cleaning employees
DESCRIBE employees;
# Missing values
SELECT
    COUNT(*) AS total_records,
    SUM(store_id IS NULL) AS missing_store_id,
    SUM(name IS NULL) AS missing_name,
    SUM(position IS NULL) AS missing_position
FROM employees;


# Duplicate records (all columns)
SELECT
    employee_id,
    store_id,
    name,
    position,
    COUNT(*) AS duplicate_count
FROM employees
GROUP BY employee_id, store_id, name, position
HAVING COUNT(*) > 1;


# Invalid records
SELECT *
FROM employees
WHERE employee_id <= 0
   OR store_id <= 0
   OR TRIM(name) = ''
   OR TRIM(position) = '';


# Unwanted spaces
SELECT *
FROM employees
WHERE name <> TRIM(name)
   OR position <> TRIM(position);


# Empty strings
SELECT
    SUM(TRIM(name) = '') AS empty_name,
    SUM(TRIM(position) = '') AS empty_position
FROM employees;
SELECT 'Customers' AS table_name, COUNT(*) AS total_records FROM customers
UNION ALL
SELECT 'Products', COUNT(*) FROM products
UNION ALL
SELECT 'Transactions', COUNT(*) FROM transactions
UNION ALL
SELECT 'Discounts', COUNT(*) FROM discounts
UNION ALL
SELECT 'Stores', COUNT(*) FROM stores
UNION ALL
SELECT 'Employees', COUNT(*) FROM employees;
-- Transactions without matching customers
SELECT COUNT(*) AS unmatched_customers
FROM transactions t
LEFT JOIN customers c ON t.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- Transactions without matching products
SELECT COUNT(*) AS unmatched_products
FROM transactions t
LEFT JOIN products p ON t.product_id = p.product_id
WHERE p.product_id IS NULL;

-- Transactions without matching stores
SELECT COUNT(*) AS unmatched_stores
FROM transactions t
LEFT JOIN stores s ON t.store_id = s.store_id
WHERE s.store_id IS NULL;

-- Transactions without matching employees
SELECT COUNT(*) AS unmatched_employees
FROM transactions t
LEFT JOIN employees e ON t.employee_id = e.employee_id
WHERE e.employee_id IS NULL;

-- Employees without matching stores
SELECT COUNT(*) AS unmatched_employee_stores
FROM employees e
LEFT JOIN stores s ON e.store_id = s.store_id
WHERE s.store_id IS NULL;
SELECT COUNT(*) AS null_currency_records
FROM transactions
WHERE currency IS NULL;
SELECT COUNT(*) AS blank_currency_records
FROM transactions
WHERE TRIM(currency) = '';
SELECT
    currency,
    COUNT(*) AS total_records
FROM transactions
GROUP BY currency;

#BUSINESS QUESTIONS....
#What is the total revenue, quantity sold, and number of transactions?
SELECT
    currency,
    currency_symbol,
    SUM(CASE
        WHEN transaction_type = 'Sale' THEN line_total
        ELSE 0
    END) AS gross_sales_revenue,
    SUM(CASE
        WHEN transaction_type = 'Return' THEN line_total
        ELSE 0
    END) AS return_amount,
    SUM(line_total) AS net_revenue,
    SUM(CASE
        WHEN transaction_type = 'Sale' THEN quantity
        ELSE 0
    END) AS total_quantity_sold,
    COUNT(DISTINCT CASE
        WHEN transaction_type = 'Sale' THEN invoice_id
    END) AS total_sales_invoices
FROM transactions
GROUP BY currency, currency_symbol
ORDER BY net_revenue DESC;

#2. Which product categories and subcategories generate the highest revenue?
SELECT
    p.category,
    p.sub_category,
    t.currency,
    SUM(t.quantity) AS total_quantity_sold,
    SUM(t.line_total) AS total_revenue
FROM transactions t
JOIN products p
    ON t.product_id = p.product_id
WHERE t.transaction_type = 'Sale'
GROUP BY
    p.category,
    p.sub_category,
    t.currency
ORDER BY total_revenue DESC;

#Which countries and cities generate the highest sales revenue?
SELECT
    s.country,
    s.city,
    s.store_name,
    t.currency,
    COUNT(DISTINCT t.invoice_id) AS total_invoices,
    SUM(t.quantity) AS total_quantity_sold,
    SUM(t.line_total) AS total_revenue
FROM transactions t
JOIN stores s
    ON t.store_id = s.store_id
WHERE t.transaction_type = 'Sale'
GROUP BY
    s.country,
    s.city,
    s.store_name,
    t.currency
ORDER BY total_revenue DESC;

#4. Who are the top 10 customers by total purchase amount, and which countries are they from?
SELECT
    c.customer_id,
    c.name AS customer_name,
    c.country,
    t.currency,
    COUNT(DISTINCT t.invoice_id) AS total_invoices,
    SUM(t.line_total) AS total_purchase_amount
FROM transactions t
JOIN customers c
    ON t.customer_id = c.customer_id
WHERE t.transaction_type = 'Sale'
GROUP BY
    c.customer_id,
    c.name,
    c.country,
    t.currency
ORDER BY total_purchase_amount DESC
LIMIT 10;

#5. Which product colors and sizes are most popular based on quantity sold?
SELECT
    p.category,
    t.color,
    t.size,
    SUM(t.quantity) AS total_quantity_sold,
    COUNT(DISTINCT t.product_id) AS different_products
FROM transactions t
JOIN products p
    ON t.product_id = p.product_id
WHERE t.transaction_type = 'Sale'
GROUP BY
    p.category,
    t.color,
    t.size
ORDER BY total_quantity_sold DESC;

#6. What are the monthly sales trends, and which month has the highest revenue?
SELECT
    YEAR(transaction_date) AS sales_year,
    MONTH(transaction_date) AS sales_month,
    MONTHNAME(transaction_date) AS month_name,
    currency,
    SUM(line_total) AS monthly_revenue,
    SUM(quantity) AS total_quantity_sold,
    COUNT(DISTINCT invoice_id) AS total_invoices
FROM transactions
WHERE transaction_type = 'Sale'
GROUP BY
    YEAR(transaction_date),
    MONTH(transaction_date),
    MONTHNAME(transaction_date),
    currency
ORDER BY
    sales_year,
    sales_month,
    currency;
    
#7. Which employees generate the highest sales revenue, and which stores do they work in?
SELECT
    e.employee_id,
    e.name AS employee_name,
    e.position,
    s.store_name,
    s.city,
    s.country,
    t.currency,
    COUNT(DISTINCT t.invoice_id) AS total_invoices,
    SUM(t.line_total) AS total_revenue
FROM transactions t
JOIN employees e
    ON t.employee_id = e.employee_id
JOIN stores s
    ON e.store_id = s.store_id
WHERE t.transaction_type = 'Sale'
GROUP BY
    e.employee_id,
    e.name,
    e.position,
    s.store_name,
    s.city,
    s.country,
    t.currency
ORDER BY total_revenue DESC;

#8. Which payment methods are most commonly used, and how much revenue does each generate?
SELECT
    payment_method,
    currency,
    COUNT(*) AS total_transaction_lines,
    COUNT(DISTINCT invoice_id) AS total_invoices,
    SUM(line_total) AS total_revenue
FROM transactions
WHERE transaction_type = 'Sale'
GROUP BY
    payment_method,
    currency
ORDER BY total_invoices DESC;

#9. How do discounts vary across product categories and subcategories?
SELECT
    p.category,
    p.sub_category,
    t.currency,
    COUNT(*) AS total_transaction_lines,
    ROUND(AVG(t.discount), 2) AS average_discount,
    MIN(t.discount) AS minimum_discount,
    MAX(t.discount) AS maximum_discount,
    SUM(t.line_total) AS total_sales_revenue
FROM transactions t
JOIN products p
    ON t.product_id = p.product_id
WHERE t.transaction_type = 'Sale'
GROUP BY
    p.category,
    p.sub_category,
    t.currency
ORDER BY average_discount DESC;
SELECT
    category,
    sub_category,
    description,
    discount,
    start_date,
    end_date
FROM discounts
ORDER BY discount DESC;

#10. Which stores have the highest number of employees, and how does their sales performance compare?
SELECT
    s.store_id,
    s.store_name,
    s.city,
    s.country,
    s.number_of_employees,
    COALESCE(e.actual_employee_count, 0) AS actual_employee_count,
    COALESCE(t.total_invoices, 0) AS total_invoices,
    t.currency,
    COALESCE(t.total_revenue, 0) AS total_revenue
FROM stores s
LEFT JOIN (
    SELECT
        store_id,
        COUNT(*) AS actual_employee_count
    FROM employees
    GROUP BY store_id
) e
    ON s.store_id = e.store_id
LEFT JOIN (
    SELECT
        store_id,
        currency,
        COUNT(DISTINCT invoice_id) AS total_invoices,
        SUM(line_total) AS total_revenue
    FROM transactions
    WHERE transaction_type = 'Sale'
    GROUP BY store_id, currency
) t
    ON s.store_id = t.store_id
ORDER BY total_revenue DESC;


-- =====================================================
-- GLOBAL FASHION RETAIL PROJECT
-- FINDINGS AND RECOMMENDATIONS
-- =====================================================


-- =====================================================
-- 1. FINDINGS
-- =====================================================


-- 1. Overall Store Performance

-- The dataset contains 35 stores across multiple countries.
-- Only 3 stores (New York, Los Angeles and Chicago)
-- have recorded sales.
-- The remaining 32 stores show zero sales revenue
-- and zero invoices in the results.
-- The three active stores generated a combined revenue
-- of $49,082,348.98 USD.


-- 2. Top-Performing Stores

-- Store          Revenue (USD)       Revenue Share
-- New York       22,479,565.75       45.8%
-- Los Angeles    21,424,373.36       43.6%
-- Chicago         5,178,409.87       10.5%

-- New York is the highest-revenue store.
-- Los Angeles is a close second.
-- Chicago contributes a considerably smaller share
-- of total revenue.


-- 3. Employee Information

-- New York has 13 actual employees, compared with
-- 10 planned employees.
-- Los Angeles has 11 actual employees, compared with
-- 8 planned employees.
-- Chicago has 12 actual employees, compared with
-- 9 planned employees.
-- All three active stores have three more employees
-- than their listed planned employee counts.


-- 4. Data Quality

-- The transactions.currency column has no NULL records
-- according to the SQL check.
-- Blank currency values in the store analysis are caused
-- by stores without matching sales records, rather than
-- necessarily indicating missing currency data.


-- =====================================================
-- 2. RECOMMENDATIONS
-- =====================================================


-- 1. Investigate Stores Without Sales:
-- Check whether the 32 stores are inactive, newly
-- established, or missing transaction data.


-- 2. Improve Store Performance:
-- Study the successful sales practices of New York
-- and Los Angeles and identify opportunities to improve
-- performance at other locations.


-- 3. Analyze Chicago's Performance:
-- Investigate why Chicago generates considerably
-- less revenue than New York and Los Angeles.


-- 4. Optimize Employee Allocation:
-- Compare employee numbers with store sales, workload
-- and customer demand before making staffing decisions.


-- 5. Improve Sales Monitoring:
-- Track store revenue, invoice counts and sales quantities
-- regularly to identify performance changes.


-- 6. Strengthen Product Strategies:
-- Use product category, size and colour sales analysis
-- to understand customer preferences and improve
-- inventory planning.


-- 7. Improve Customer Retention:
-- Use customer purchase patterns to develop loyalty
-- programs, personalized offers and targeted promotions.


-- 8. Optimize Discounts:
-- Evaluate whether discounts increase sales volume
-- and revenue sufficiently to justify reduced selling prices.


-- 9. Improve Payment Convenience:
-- Use payment method analysis to identify popular
-- payment options and ensure customers have convenient choices.


-- 10. Monitor Monthly Sales Trends:
-- Identify seasonal demand and plan promotions,
-- inventory and staffing accordingly.


-- =====================================================
-- 3. OVERALL CONCLUSION
-- =====================================================

-- The Global Fashion Retail dataset provides useful
-- information about sales performance, customers,
-- products, employees, discounts and store operations.
--
-- New York and Los Angeles are the major revenue-generating
-- locations, while Chicago contributes a smaller share.
--
-- The absence of recorded sales for 32 stores is an
-- important issue that requires further investigation.
--
-- SQL analysis can help the business understand customer
-- behaviour, improve sales strategies, optimize operations
-- and support better business decisions.

-- =====================================================
-- END OF FINDINGS AND RECOMMENDATIONS
-- =====================================================


