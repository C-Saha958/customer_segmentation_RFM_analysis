-- 02_customer_analysis.sql
-- Project: Customer Segmentation & RFM Analytics
-- Purpose:
--   Create customer-level purchasing summaries before RFM
--   scoring and segmentation.


-- 1. Customer-level purchasing summary
-- Each row represents one customer.
-- Returns/cancellations are excluded from purchase analysis.

SELECT
    customer_id,

    MAX(invoice_date) AS last_purchase_date,

    COUNT(DISTINCT invoice) AS total_orders,

    SUM(quantity * price) AS total_spent

FROM online_retail_cleaned

WHERE quantity > 0
  AND price > 0

GROUP BY customer_id

ORDER BY total_spent DESC;


-- 2. Customer-level summary with average order value

SELECT
    customer_id,

    COUNT(DISTINCT invoice) AS total_orders,

    SUM(quantity * price) AS total_spent,

    ROUND(
        SUM(quantity * price)
        / NULLIF(COUNT(DISTINCT invoice), 0),
        2
    ) AS average_order_value

FROM online_retail_cleaned

WHERE quantity > 0
  AND price > 0

GROUP BY customer_id

ORDER BY total_spent DESC;

-- 3. Summary statistics across customers

WITH customer_summary AS (

    SELECT
        customer_id,
        COUNT(DISTINCT invoice) AS total_orders,
        SUM(quantity * price) AS total_spent
    FROM online_retail_cleaned
    WHERE quantity > 0
      AND price > 0
    GROUP BY customer_id

)

SELECT
    COUNT(*) AS total_customers,
    ROUND(AVG(total_orders), 2) AS avg_orders_per_customer,
    ROUND(AVG(total_spent), 2) AS avg_customer_spend,
    MIN(total_spent) AS minimum_customer_spend,
    MAX(total_spent) AS maximum_customer_spend

FROM customer_summary;