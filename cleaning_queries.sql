
						-- STAGE 3: DATA CLEANING
						-- Project: Real Estate Property Analytics
						-- Purpose: Clean messy agent names, addresses, and handle NULLs

-- ---------------------------------------------------
-- 1. Clean agent names — remove extra spaces, fix case
-- ---------------------------------------------------
SELECT 
    agent_name AS original_name,
    INITCAP(TRIM(agent_name)) AS name_correction
FROM agents;


-- ---------------------------------------------------
-- 2. Clean property addresses — remove extra spaces, standardize case
-- (LENGTH before/after shown to visually confirm cleaning worked)
-- ---------------------------------------------------
SELECT 
    sector_address,
    LENGTH(sector_address) AS before_clean,
    INITCAP(TRIM(sector_address)) AS clean_address,
    LENGTH(INITCAP(TRIM(sector_address))) AS after_clean
FROM properties;


-- ---------------------------------------------------
-- 3. Extract city name from sector_address
-- (Handles addresses with multiple commas using REVERSE + SPLIT_PART trick)
-- NOTE: TRIM() added at the end to remove leading space after comma
-- ---------------------------------------------------
SELECT 
    sector_address,
    TRIM(REVERSE(SPLIT_PART(REVERSE(sector_address), ',', 1))) AS city_name
FROM properties;


-- ---------------------------------------------------
-- 4. Find all properties where price is NULL
-- ---------------------------------------------------
SELECT * 
FROM properties
WHERE price IS NULL;


-- ---------------------------------------------------
-- 5. Replace NULL prices with 0 temporarily (using COALESCE)
-- Just to observe the effect — not the final treatment (see Stage 4, Q22)
-- ---------------------------------------------------
SELECT 
    price,
    COALESCE(price, 0) AS replacing_null
FROM properties;


-- ---------------------------------------------------
-- 6. Find all properties where bedrooms is NULL
-- Explanation: Commercial properties, Plots, and Shops don't have a
-- "bedrooms" concept — so NULL here is expected and valid, not an error.
-- ---------------------------------------------------
SELECT * 
FROM properties
WHERE bedrooms IS NULL;