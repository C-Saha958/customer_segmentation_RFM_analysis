-- 03_rfm_calculation.sql
-- Project: Customer Segmentation & RFM Analytics
-- Purpose:
--   Calculate customer-level Recency, Frequency and Monetary
--   values and assign 1-5 RFM scores.

-- 1. Create customer-level RFM base table
-- Only positive-quantity transactions are included because
-- returns/cancellations should not count as purchases.
DROP TABLE IF EXISTS customer_rfm;

CREATE TABLE customer_rfm AS
SELECT
    customer_id,

    -- Most recent purchase date
    MAX(invoice_date) AS last_purchase_date,

    -- Number of unique purchase orders
    COUNT(DISTINCT invoice) AS frequency,

    -- Total purchase value
    SUM(quantity * price) AS monetary

FROM online_retail_cleaned

WHERE quantity > 0
  AND price > 0

GROUP BY customer_id;


-- 2. Check number of customers in RFM base table

SELECT
    COUNT(*) AS total_customers
FROM customer_rfm;


-- 3. Add Recency column
ALTER TABLE customer_rfm
ADD COLUMN recency INTEGER;


-- 4. Calculate Recency
-- Analysis date is the last purchase date in the dataset.


UPDATE customer_rfm
SET recency =
    (
        SELECT MAX(invoice_date)::date
        FROM online_retail_cleaned
        WHERE quantity > 0
          AND price > 0
    )
    - last_purchase_date::date;


-- 5. Preview customer RFM metrics

SELECT
    customer_id,
    last_purchase_date,
    recency,
    frequency,
    monetary
FROM customer_rfm
ORDER BY recency
LIMIT 10;


-- 6. Calculate RFM range and average statistics

SELECT
    MIN(recency) AS min_recency,
    MAX(recency) AS max_recency,
    ROUND(AVG(recency), 2) AS avg_recency,

    MIN(frequency) AS min_frequency,
    MAX(frequency) AS max_frequency,
    ROUND(AVG(frequency), 2) AS avg_frequency,

    MIN(monetary) AS min_monetary,
    MAX(monetary) AS max_monetary,
    ROUND(AVG(monetary), 2) AS avg_monetary

FROM customer_rfm;


-- 7. Create 1-5 RFM scores
-- Recency:
--   Lower recency = better
--   Therefore ORDER BY recency DESC

-- Frequency:
--   Higher frequency = better
--   Therefore ORDER BY frequency ASC

-- Monetary:
--   Higher monetary value = better
--   Therefore ORDER BY monetary ASC

DROP TABLE IF EXISTS customer_rfm_scored;

CREATE TABLE customer_rfm_scored AS

WITH scored AS (

    SELECT
        customer_id,
        last_purchase_date,
        recency,
        frequency,
        monetary,

        NTILE(5) OVER (
            ORDER BY recency DESC
        ) AS recency_score,

        NTILE(5) OVER (
            ORDER BY frequency
        ) AS frequency_score,

        NTILE(5) OVER (
            ORDER BY monetary
        ) AS monetary_score

    FROM customer_rfm
)

SELECT
    customer_id,
    last_purchase_date,
    recency,
    frequency,
    monetary,
    recency_score,
    frequency_score,
    monetary_score

FROM scored;


-- 8. Inspect RFM scores
SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    recency_score,
    frequency_score,
    monetary_score
FROM customer_rfm_scored
ORDER BY customer_id
LIMIT 20;


-- 9. Create combined RFM score
-- Example:
--   545 = Recency 5, Frequency 4, Monetary 5


ALTER TABLE customer_rfm_scored
ADD COLUMN rfm_score VARCHAR(3);


UPDATE customer_rfm_scored
SET rfm_score =
    recency_score::text ||
    frequency_score::text ||
    monetary_score::text;


-- 10. Validate combined RFM score

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    recency_score,
    frequency_score,
    monetary_score,
    rfm_score
FROM customer_rfm_scored
ORDER BY customer_id
LIMIT 20;