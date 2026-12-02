
/*
PROJECT: E-commerce Checkout A/B Testing
FILE: 01_data_validation.sql
PURPOSE: Validate dataset quality, uniqueness, completeness,
         data ranges, and experiment group distribution.
*/

-- =============================================
-- 1. INITIAL DATA EXPLORATION
-- =============================================

-- Preview sample records
SELECT TOP 20 *
FROM dbo.ecommerce_checkout_AB_test;

-- Check total number of records
SELECT COUNT(*) AS total_records
FROM dbo.ecommerce_checkout_AB_test;
-- Expected: 20,000

-- Check unique visitors
SELECT COUNT(DISTINCT visitor_id) AS unique_visitors
FROM dbo.ecommerce_checkout_AB_test;
-- Expected: 20,000


-- =============================================
-- 2. CHECK VISITOR UNIQUENESS
-- =============================================

-- Identify duplicate visitor IDs
SELECT
    visitor_id,
    COUNT(*) AS record_count
FROM dbo.ecommerce_checkout_AB_test
GROUP BY visitor_id
HAVING COUNT(*) > 1;
-- Expected: No records returned


-- =============================================
-- 3. CHECK MISSING VALUES
-- =============================================

-- Check missing visitor IDs
SELECT *
FROM dbo.ecommerce_checkout_AB_test
WHERE visitor_id IS NULL;

-- Check NULL values across all relevant columns
SELECT *
FROM dbo.ecommerce_checkout_AB_test
WHERE visitor_id IS NULL
   OR experiment_date IS NULL
   OR variant IS NULL
   OR device_type IS NULL
   OR traffic_source IS NULL
   OR country IS NULL
   OR converted IS NULL
   OR order_value IS NULL
   OR checkout_error IS NULL
   OR page_load_seconds IS NULL;
-- Expected: No records returned


-- =============================================
-- 4. VALIDATE BINARY COLUMN VALUES
-- =============================================

-- Check distinct values in converted
SELECT DISTINCT converted
FROM dbo.ecommerce_checkout_AB_test;
-- Expected: 0 and 1

-- Check distinct values in checkout_error
SELECT DISTINCT checkout_error
FROM dbo.ecommerce_checkout_AB_test;
-- Expected: 0 and 1


-- =============================================
-- 5. CHECK PAGE-LOAD TIME RANGE
-- =============================================

SELECT
    MIN(page_load_seconds) AS min_page_load,
    MAX(page_load_seconds) AS max_page_load,
    AVG(page_load_seconds) AS avg_page_load
FROM dbo.ecommerce_checkout_AB_test;


-- =============================================
-- 6. VALIDATE CONTROL / TREATMENT SPLIT
-- =============================================

SELECT
    variant,
    COUNT(*) AS visitors
FROM dbo.ecommerce_checkout_AB_test
GROUP BY variant
ORDER BY variant;
-- Expected: 10,000 visitors in each group
