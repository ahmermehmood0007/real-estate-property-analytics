-- =====================================================
-- STAGE 4: BUSINESS ANALYSIS
-- Project: Real Estate Property Analytics
-- Section C — Subqueries & CTEs
-- =====================================================


-- ---------------------------------------------------
-- 9. Find properties priced above the overall average price
-- (using a subquery)
-- ---------------------------------------------------
SELECT 
    property_id,
    title,
    property_type,
    sector_address,
    price
FROM properties
WHERE price > (SELECT AVG(price) FROM properties);

-- Bonus version: also show the overall average and how much
-- each property is above it (using a window function)
SELECT 
    property_id,
    title,
    price,
    ROUND(AVG(price) OVER(), 2) AS overall_avg,
    price - AVG(price) OVER() AS above_by
FROM properties
WHERE price > (SELECT AVG(price) FROM properties);


-- ---------------------------------------------------
-- 10. Using a CTE, find agents with more than 3 listed properties
-- ---------------------------------------------------
WITH listed_properties AS (
    SELECT 
        a.agent_id,
        a.agent_name,
        COUNT(p.property_id) AS total_listed_properties
    FROM agents a 
    INNER JOIN properties p ON a.agent_id = p.agent_id
    GROUP BY a.agent_id, a.agent_name
)
SELECT *
FROM listed_properties
WHERE total_listed_properties > 3
ORDER BY total_listed_properties DESC;


-- ---------------------------------------------------
-- 11. Find properties that have never received any inquiry
-- (LEFT JOIN + IS NULL pattern — standard way to find "no match" records)
-- ---------------------------------------------------
SELECT 
    p.property_id,
    p.title,
    p.sector_address
FROM properties p
LEFT JOIN inquiries i ON p.property_id = i.property_id
WHERE i.inquiry_id IS NULL;