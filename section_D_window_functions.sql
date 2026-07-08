-- =====================================================
-- STAGE 4: BUSINESS ANALYSIS
-- Project: Real Estate Property Analytics
-- Section D — Window Functions
-- =====================================================


-- ---------------------------------------------------
-- 12. Rank properties within each city by price (highest to lowest)
-- ---------------------------------------------------
SELECT 
    p.property_id,
    p.price,
    c.city_name,
    RANK() OVER (PARTITION BY p.city_id ORDER BY p.price DESC) AS price_rank
FROM properties p
INNER JOIN cities c ON p.city_id = c.city_id;


-- ---------------------------------------------------
-- 13. For properties with price history, show the previous price
-- using LAG()
-- NOTE: Must use price_history table (not properties) — since
-- properties has only ONE row per property_id, LAG() has nothing
-- to look back at there. price_history has multiple rows per
-- property_id (one per price change), which is what LAG() needs.
-- ---------------------------------------------------
SELECT 
    property_id,
    old_price,
    new_price,
    change_date,
    LAG(new_price) OVER (PARTITION BY property_id ORDER BY change_date) AS previous_price
FROM price_history
ORDER BY property_id, change_date;


-- ---------------------------------------------------
-- 14. Find the top 2 most expensive properties in each city

-- NOTE 1: Partition must be by city_id (the grouping level we want
-- "top N" within) — not property_id, which is already unique per
-- row and would make every property rank #1 in its own "group".
-- NOTE 2: WHERE p.price IS NOT NULL excludes properties with no
-- price — otherwise PostgreSQL ranks NULLs first in DESC order,
-- incorrectly making them "rank 1".
-- NOTE 3: Use price_rank <= 2 (not = 2) to capture both rank 1
-- AND rank 2 — "=2" only grabs the 2nd position and skips rank 1.
-- ---------------------------------------------------
WITH ranked_properties AS (
    SELECT 
        p.property_id,
        p.price,
        c.city_name,
        RANK() OVER (PARTITION BY p.city_id ORDER BY p.price DESC) AS price_rank
    FROM properties p
    INNER JOIN cities c ON p.city_id = c.city_id
    WHERE p.price IS NOT NULL
)
SELECT *
FROM ranked_properties
WHERE price_rank <= 2
ORDER BY city_name, price_rank;