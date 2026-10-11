
-- 01_data_validation.sql
-- Project: Customer Segmentation & RFM Analytics
-- Purpose:
--   Create the cleaned transaction table and validate
--   the imported dataset before customer-level analysis.




-- 1. Create table for cleaned Online Retail data

CREATE TABLE IF NOT EXISTS online_retail_cleaned (
    invoice VARCHAR(20),
    stock_code VARCHAR(20),
    description TEXT,
    quantity INTEGER,
    invoice_date TIMESTAMP,
    price NUMERIC(10,2),
    customer_id INTEGER,
    country VARCHAR(100)
);

-- 2. Check total number of imported rows

SELECT
    COUNT(*) AS total_rows
FROM online_retail_cleaned;


-- ------------------------------------------------------------
-- 3. Preview imported data
-- ------------------------------------------------------------

SELECT
    *
FROM online_retail_cleaned
LIMIT 10;


-- 4. Check earliest and latest transaction dates

SELECT
    MIN(invoice_date) AS first_transaction,
    MAX(invoice_date) AS last_transaction
FROM online_retail_cleaned;

-- 5. Check negative quantities
--
-- Negative quantities represent returns/cancellations
-- and are excluded from purchase-based RFM analysis.

SELECT
    COUNT(*) AS negative_quantity_rows
FROM online_retail_cleaned
WHERE quantity < 0;


-- 6. Check zero quantities
-- Zero-quantity rows should not exist after cleaning.


SELECT
    COUNT(*) AS zero_quantity_rows
FROM online_retail_cleaned
WHERE quantity = 0;


-- 7. Check invalid prices
-- All retained transaction records should have positive prices.

SELECT
    COUNT(*) AS invalid_price_rows
FROM online_retail_cleaned
WHERE price <= 0;


-- 8. Check missing customer IDs

SELECT
    COUNT(*) AS missing_customer_id_rows
FROM online_retail_cleaned
WHERE customer_id IS NULL;


-- 9. Check for remaining exact duplicate rows

SELECT
    COUNT(*) AS duplicate_rows
FROM (
    SELECT
        invoice,
        stock_code,
        description,
        quantity,
        invoice_date,
        price,
        customer_id,
        country,
        COUNT(*) AS row_count
    FROM online_retail_cleaned
    GROUP BY
        invoice,
        stock_code,
        description,
        quantity,
        invoice_date,
        price,
        customer_id,
        country
    HAVING COUNT(*) > 1
) AS duplicates;


-- 10. Count unique customers
SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM online_retail_cleaned;


-- 11. Calculate purchase-based orders and sales value
-- Only positive-quantity transactions are treated as purchases.

SELECT
    COUNT(DISTINCT invoice) AS total_orders,
    SUM(quantity * price) AS total_sales_value
FROM online_retail_cleaned
WHERE quantity > 0
  AND price > 0;

-- 12. Check number of purchase transactions

SELECT
    COUNT(*) AS purchase_transaction_rows
FROM online_retail_cleaned
WHERE quantity > 0
  AND price > 0;