-- =====================================================
-- STAGE 4: BUSINESS ANALYSIS
-- Project: Real Estate Property Analytics
-- Section A — Basic Joins & Filtering
-- =====================================================


-- ---------------------------------------------------
-- 1. Show all properties with their city name and agent name
-- ---------------------------------------------------
SELECT 
    p.property_id,
    p.title,
    p.property_type,
    c.city_name,
    a.agent_name,
    p.sector_address,
    p.area_marla,
    p.bedrooms,
    p.price,
    p.listing_date,
    p.status
FROM properties p
INNER JOIN cities c ON p.city_id = c.city_id
INNER JOIN agents a ON p.agent_id = a.agent_id;


-- ---------------------------------------------------
-- 2. Show only 'Available' properties along with agent name and phone
-- ---------------------------------------------------
SELECT 
    p.property_id,
    p.status,
    a.agent_name,
    a.phone
FROM properties p
INNER JOIN agents a ON p.agent_id = a.agent_id
WHERE p.status = 'Available';


-- ---------------------------------------------------
-- 3. Find all properties in 'Islamabad' priced above 20,000,000
-- ---------------------------------------------------
SELECT 
    p.sector_address,
    p.price,
    c.city_name
FROM properties p
INNER JOIN cities c ON p.city_id = c.city_id
WHERE p.price > 20000000 
  AND c.city_name = 'Islamabad';


-- ---------------------------------------------------
-- 4. List all agents with their city — include agents even if
-- they have no properties listed (LEFT JOIN on properties only,
-- since every agent always has a city but not always a property)
-- ---------------------------------------------------
SELECT 
    a.agent_id,
    a.agent_name,
    c.city_name,
    p.property_id,
    p.sector_address
FROM agents a
INNER JOIN cities c ON a.city_id = c.city_id
LEFT JOIN properties p ON a.agent_id = p.agent_id;