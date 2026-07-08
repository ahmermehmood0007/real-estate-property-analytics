-- =====================================================
-- STAGE 1: DATABASE SCHEMA
-- Project: Real Estate Property Analytics
-- Purpose: Create all 5 tables with proper relationships (PK/FK)
--
-- Relationship Hierarchy:
--   cities (no FK)
--     -> agents (FK: city_id)
--       -> properties (FK: city_id, agent_id)
--         -> inquiries (FK: property_id)
--         -> price_history (FK: property_id)
--
-- IMPORTANT: Run these CREATE TABLE statements in this exact
-- order, since each table depends on the one(s) before it.
-- =====================================================


-- ---------------------------------------------------
-- Table 1: cities
-- Purpose: Master list of cities (Islamabad, Rawalpindi, etc.)
-- No FK — this is the top of the hierarchy
-- ---------------------------------------------------
CREATE TABLE cities (
    city_id SERIAL PRIMARY KEY,
    city_name VARCHAR(50) NOT NULL,
    province VARCHAR(50)
);


-- ---------------------------------------------------
-- Table 2: agents
-- Purpose: Real estate agents who list/sell properties
-- FK: city_id -> cities(city_id)  [Which city this agent belongs to]
-- ---------------------------------------------------
CREATE TABLE agents (
    agent_id SERIAL PRIMARY KEY,
    agent_name VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100),
    city_id INT REFERENCES cities(city_id),
    join_date DATE
);


-- ---------------------------------------------------
-- Table 3: properties
-- Purpose: Core table — all property listings
-- FK: city_id  -> cities(city_id)   [Which city the property is in]
-- FK: agent_id -> agents(agent_id)  [Which agent is handling it]
-- ---------------------------------------------------
CREATE TABLE properties (
    property_id SERIAL PRIMARY KEY,
    title VARCHAR(150),
    property_type VARCHAR(30),
    city_id INT REFERENCES cities(city_id),
    sector_address VARCHAR(200),
    area_marla NUMERIC(6,2),
    bedrooms INT,
    price NUMERIC(12,2),
    listing_date DATE,
    status VARCHAR(20),
    agent_id INT REFERENCES agents(agent_id)
);


-- ---------------------------------------------------
-- Table 4: inquiries
-- Purpose: Tracks customer interest in properties
-- FK: property_id -> properties(property_id)  [Which property this inquiry is about]
-- ---------------------------------------------------
CREATE TABLE inquiries (
    inquiry_id SERIAL PRIMARY KEY,
    property_id INT REFERENCES properties(property_id),
    customer_name VARCHAR(100),
    customer_phone VARCHAR(20),
    inquiry_date DATE,
    inquiry_type VARCHAR(20)
);


-- ---------------------------------------------------
-- Table 5: price_history
-- Purpose: Tracks price changes over time for each property
-- FK: property_id -> properties(property_id)  [Which property's price changed]
-- ---------------------------------------------------
CREATE TABLE price_history (
    history_id SERIAL PRIMARY KEY,
    property_id INT REFERENCES properties(property_id),
    old_price NUMERIC(12,2),
    new_price NUMERIC(12,2),
    change_date DATE
);


-- ---------------------------------------------------
-- Verification: confirm all tables created successfully
-- ---------------------------------------------------
SELECT * FROM cities;
SELECT * FROM agents;
SELECT * FROM properties;
SELECT * FROM inquiries;
SELECT * FROM price_history;