-- =====================================================
-- STAGE 4: BUSINESS ANALYSIS
-- Project: Real Estate Property Analytics
-- Section G — String Functions & NULL Handling (Final Clean Versions)
-- =====================================================


-- ---------------------------------------------------
-- 20. Produce the final cleaned version of agent names
-- (ready to use in reports)
-- ---------------------------------------------------
SELECT 
    agent_id,
    agent_name AS original_name,
    INITCAP(TRIM(agent_name)) AS clean_agent_name
FROM agents;


-- ---------------------------------------------------
-- 21. Extract city name from every property's address
-- (final version, using the reliable REVERSE + SPLIT_PART trick)
-- ---------------------------------------------------
SELECT 
    property_id,
    sector_address,
    TRIM(REVERSE(SPLIT_PART(REVERSE(sector_address), ',', 1))) AS extracted_city
FROM properties;


-- ---------------------------------------------------
-- 22. Replace NULL prices with the average price of that
-- property's city (not just 0)
-- Logic: First calculate average price per city (excluding
-- NULLs), then COALESCE each property's price with its city's
-- average if the price itself is missing.
-- ---------------------------------------------------
WITH city_avg_price AS (
    SELECT 
        city_id, 
        ROUND(AVG(price), 2) AS avg_city_price
    FROM properties
    WHERE price IS NOT NULL
    GROUP BY city_id
)
SELECT 
    p.property_id,
    p.title,
    c.city_name,
    p.price AS original_price,
    COALESCE(p.price, ca.avg_city_price) AS final_price
FROM properties p
INNER JOIN cities c ON p.city_id = c.city_id
INNER JOIN city_avg_price ca ON p.city_id = ca.city_id;