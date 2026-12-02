
/*
PROJECT: E-commerce Checkout A/B Testing
FILE: 02_experiment_analysis.sql
PURPOSE: Compare control and treatment groups using
         conversion, experiment quality, and business metrics.
*/

-- =============================================
-- 1. OVERALL CONVERSION ANALYSIS
-- =============================================

-- Total conversions across both variants
SELECT
    SUM(CAST(converted AS INT)) AS total_conversions
FROM dbo.ecommerce_checkout_AB_test;
-- Expected: 1,194


-- Conversion count by variant
SELECT
    variant,
    SUM(CAST(converted AS INT)) AS total_conversions
FROM dbo.ecommerce_checkout_AB_test
GROUP BY variant
ORDER BY variant;


-- Compare visitors, conversions, and conversion rates
SELECT
    variant,
    COUNT(*) AS visitors,
    SUM(CAST(converted AS INT)) AS conversions,
    CAST(
        SUM(CAST(converted AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS conversion_rate_pct
FROM dbo.ecommerce_checkout_AB_test
GROUP BY variant
ORDER BY variant;

/*
OBSERVATIONS:
Control A: 5.51% conversion rate
Treatment B: 6.43% conversion rate
Absolute lift: 0.92 percentage points
Relative lift: approximately 16.7%
*/


-- =============================================
-- 2. EXPERIMENT QUALITY CHECKS
-- =============================================

-- Compare device-type distribution and conversion rates
SELECT
    variant,
    device_type,
    COUNT(*) AS visitors,
    SUM(CAST(converted AS INT)) AS conversions,
    CAST(
        SUM(CAST(converted AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS conversion_rate_pct
FROM dbo.ecommerce_checkout_AB_test
GROUP BY variant, device_type
ORDER BY device_type, variant;


-- Compare traffic-source distribution and conversion rates
SELECT
    variant,
    traffic_source,
    COUNT(*) AS visitors,
    SUM(CAST(converted AS INT)) AS conversions,
    CAST(
        SUM(CAST(converted AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS conversion_rate_pct
FROM dbo.ecommerce_checkout_AB_test
GROUP BY variant, traffic_source
ORDER BY traffic_source, variant;


-- Compare country distribution and conversion rates
SELECT
    variant,
    country,
    COUNT(*) AS visitors,
    SUM(CAST(converted AS INT)) AS conversions,
    CAST(
        SUM(CAST(converted AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS conversion_rate_pct
FROM dbo.ecommerce_checkout_AB_test
GROUP BY variant, country
ORDER BY country, variant;


-- =============================================
-- 3. BUSINESS PERFORMANCE ANALYSIS
-- =============================================

-- Calculate AOV, total revenue, and revenue per visitor
SELECT
    variant,
    COUNT(*) AS total_visitors,
    SUM(CAST(converted AS INT)) AS conversions,

    CAST(
        AVG(CASE
            WHEN converted = 1 THEN order_value
        END) AS DECIMAL(10,2)
    ) AS avg_order_value,

    CAST(
        SUM(order_value) AS DECIMAL(12,2)
    ) AS total_revenue,

    CAST(
        SUM(order_value) * 1.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS revenue_per_visitor

FROM dbo.ecommerce_checkout_AB_test
GROUP BY variant
ORDER BY variant;


/*
BUSINESS OBSERVATIONS:

Variant A:
- 551 conversions
- AOV: $92.70
- Total revenue: $51,076.46
- Revenue per visitor: $5.11

Variant B:
- 643 conversions
- AOV: $93.30
- Total revenue: $59,993.09
- Revenue per visitor: $6.00

Variant B generated 92 additional conversions and
$8,916.63 more observed revenue across 10,000 visitors.
*/
