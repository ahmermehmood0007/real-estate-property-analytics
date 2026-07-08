-- =====================================================
-- STAGE 5: VIEWS & INDEXES
-- Project: Real Estate Property Analytics
-- =====================================================


-- ---------------------------------------------------
-- 1. View: agent_performance_view
-- Shows each agent's name, city, and total properties listed
-- (LEFT JOIN properties so agents with 0 listings still appear)
-- ---------------------------------------------------
CREATE VIEW agent_performance_view AS
SELECT 
    a.agent_id,
    a.agent_name,
    c.city_name,
    COUNT(p.property_id) AS total_properties
FROM agents a
INNER JOIN cities c ON a.city_id = c.city_id
LEFT JOIN properties p ON a.agent_id = p.agent_id
GROUP BY a.agent_id, a.agent_name, c.city_name;

SELECT * FROM agent_performance_view;


-- ---------------------------------------------------
-- 2. View: city_price_summary
-- Shows average price and total listings per city
-- ---------------------------------------------------
CREATE VIEW city_price_summary AS
SELECT 
    c.city_name,
    ROUND(AVG(p.price), 2) AS avg_price,
    COUNT(p.property_id) AS total_listings
FROM cities c
LEFT JOIN properties p ON c.city_id = p.city_id
GROUP BY c.city_name;

SELECT * FROM city_price_summary;
CREATE VIEW city_price_summary AS
SELECT  ROUND(AVG(p.price),2)AS averge,COUNT(p.listing_date) AS total_listings,c.city_name
FROM properties p
INNER JOIN cities c
ON p.city_id=c.city_id
GROUP BY c.city_id,c.city_name;

-- ---------------------------------------------------
-- 3. View: available_luxury_properties
-- Shows only 'Available' properties priced above 40,000,000
-- ---------------------------------------------------
CREATE VIEW available_luxury_properties AS
SELECT 
    property_id,
    title,
    property_type,
    sector_address,
    price,
    status
FROM properties
WHERE status = 'Available' 
  AND price > 40000000;

SELECT * FROM available_luxury_properties;


-- ---------------------------------------------------
-- 4. Index on properties.city_id
-- Speeds up queries that filter/join on city
-- ---------------------------------------------------
CREATE INDEX idx_properties_city_id ON properties(city_id);


-- ---------------------------------------------------
-- 5. Index on properties.agent_id
-- Speeds up queries that filter/join on agent
-- ---------------------------------------------------
CREATE INDEX idx_properties_agent_id ON properties(agent_id);


-- ---------------------------------------------------
-- 6. EXPLAIN ANALYZE — check whether city_id filter uses the index
-- NOTE: On a small table like this (30 rows), PostgreSQL may still
-- choose a Sequential Scan since it's faster for tiny datasets —
-- that is expected and normal behavior, not an error. The index
-- becomes meaningfully faster once the table has thousands+ rows.
-- ---------------------------------------------------
EXPLAIN ANALYZE
SELECT * FROM properties WHERE city_id = 1;