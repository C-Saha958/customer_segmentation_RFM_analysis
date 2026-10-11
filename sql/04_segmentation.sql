-- 04_segmentation.sql
-- Project: Customer Segmentation & RFM Analytics
-- Purpose:
--   Convert RFM scores into business-oriented customer
--   segments, validate the segments, and create the final
--   customer-level dataset used in Power BI.


-- 1. Add customer segment column
ALTER TABLE customer_rfm_scored
ADD COLUMN segment VARCHAR(30);


-- 2. Assign customer segments
-- Conditions are evaluated from top to bottom.


UPDATE customer_rfm_scored
SET segment =
    CASE

        -- Recent, frequent and high-value customers
        WHEN recency_score >= 4
             AND frequency_score >= 4
             AND monetary_score >= 4
            THEN 'Champions'

        -- Recent repeat customers
        WHEN recency_score >= 4
             AND frequency_score >= 3
            THEN 'Loyal Customers'

        -- Customers with the highest monetary score
        WHEN monetary_score = 5
            THEN 'Big Spenders'

        -- Recent customers with lower frequency
        WHEN recency_score >= 4
             AND frequency_score <= 2
            THEN 'Potential Loyalists'

        -- Less recent customers with meaningful frequency
        WHEN recency_score <= 2
             AND frequency_score >= 3
            THEN 'At Risk'

        -- Long-recency and low-frequency customers
        WHEN recency_score <= 2
             AND frequency_score <= 2
            THEN 'Lost Customers'

        -- Remaining customers
        ELSE 'Others'

    END;

---
-- 3. Count customers in each segment

SELECT
    segment,
    COUNT(*) AS customer_count
FROM customer_rfm_scored
GROUP BY segment
ORDER BY customer_count DESC;

--
-- 4. Validate average customer behavior by segment
SELECT
    segment,

    COUNT(*) AS customer_count,

    ROUND(AVG(recency), 2) AS avg_recency,

    ROUND(AVG(frequency), 2) AS avg_frequency,

    ROUND(AVG(monetary), 2) AS avg_monetary,

    ROUND(AVG(recency_score), 2) AS avg_recency_score,

    ROUND(AVG(frequency_score), 2) AS avg_frequency_score,

    ROUND(AVG(monetary_score), 2) AS avg_monetary_score

FROM customer_rfm_scored

GROUP BY segment

ORDER BY
    CASE segment
        WHEN 'Champions' THEN 1
        WHEN 'Loyal Customers' THEN 2
        WHEN 'Potential Loyalists' THEN 3
        WHEN 'Big Spenders' THEN 4
        WHEN 'At Risk' THEN 5
        WHEN 'Lost Customers' THEN 6
        WHEN 'Others' THEN 7
    END;


-- 5. Calculate customer count and percentage by segment
SELECT
    segment,

    COUNT(*) AS customer_count,

    ROUND(
        COUNT(*) * 100.0
        / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage

FROM customer_rfm_scored

GROUP BY segment

ORDER BY customer_count DESC;


-- 6. Calculate revenue by segment

SELECT
    segment,

    COUNT(*) AS customer_count,

    ROUND(SUM(monetary), 2) AS total_sales_value,

    ROUND(AVG(monetary), 2) AS average_customer_value

FROM customer_rfm_scored

GROUP BY segment

ORDER BY total_sales_value DESC;


-- 7. Create final customer-level RFM dataset
--
-- This table will be exported to Power BI.
DROP TABLE IF EXISTS customer_rfm_final;

CREATE TABLE customer_rfm_final AS
SELECT
    customer_id,
    last_purchase_date,
    recency,
    frequency,
    monetary,
    recency_score,
    frequency_score,
    monetary_score,
    rfm_score,
    segment
FROM customer_rfm_scored;


-- 8. Validate final RFM table

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM customer_rfm_final;


-- 9. Check for missing segments

SELECT
    COUNT(*) AS missing_segment_rows
FROM customer_rfm_final
WHERE segment IS NULL;


-- 10. Validate segment total

SELECT
    COUNT(*) AS total_segmented_customers
FROM customer_rfm_final;


-- 11. Preview final Power BI dataset

SELECT
    *
FROM customer_rfm_final
LIMIT 10;