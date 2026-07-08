-- =====================================================
-- STAGE 4: BUSINESS ANALYSIS
-- Project: Real Estate Property Analytics
-- Section B — Aggregations & Grouping
-- =====================================================


-- ---------------------------------------------------
-- 5. Total number of properties per city
-- ---------------------------------------------------
SELECT 
    c.city_name, 
    COUNT(*) AS total_properties
FROM properties p
INNER JOIN cities c ON p.city_id = c.city_id
GROUP BY c.city_name;


-- ---------------------------------------------------
-- 6. Average property price per city
-- ---------------------------------------------------
SELECT 
    c.city_name,
    ROUND(AVG(p.price), 2) AS avg_property_price
FROM properties p
INNER JOIN cities c ON p.city_id = c.city_id
GROUP BY c.city_name;


-- ---------------------------------------------------
-- 7. Total properties handled by each agent
-- ---------------------------------------------------
SELECT 
    a.agent_id,
    a.agent_name,
    COUNT(*) AS total_properties
FROM properties p 
INNER JOIN agents a ON p.agent_id = a.agent_id
GROUP BY a.agent_id, a.agent_name;


-- ---------------------------------------------------
-- 8. Count of properties per property_type
-- ---------------------------------------------------
SELECT 
    property_type,
    COUNT(*) AS total_properties
FROM properties 
GROUP BY property_type;