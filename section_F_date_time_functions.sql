-- =====================================================
-- STAGE 4: BUSINESS ANALYSIS
-- Project: Real Estate Property Analytics
-- Section F — Date & Time Functions
-- =====================================================


-- ---------------------------------------------------
-- 17. Calculate how many days each property has been listed
-- (from listing_date to today)
-- ---------------------------------------------------
SELECT 
    property_id,
    title,
    property_type,
    listing_date,
    CURRENT_DATE - listing_date AS days_listed
FROM properties
ORDER BY days_listed DESC;


-- ---------------------------------------------------
-- 18. Count properties listed per month/year
-- ---------------------------------------------------
SELECT 
    EXTRACT(YEAR FROM listing_date) AS listing_year,
    EXTRACT(MONTH FROM listing_date) AS listing_month,
    COUNT(*) AS total_properties
FROM properties
GROUP BY 
    EXTRACT(YEAR FROM listing_date),
    EXTRACT(MONTH FROM listing_date)
ORDER BY 
    listing_year ASC,
    listing_month ASC;


-- ---------------------------------------------------
-- 19. Find 'Available' properties listed more than 90 days ago
-- (stale listings — sitting unsold/unrented too long)
-- ---------------------------------------------------
SELECT 
    property_id,
    title,
    property_type,
    listing_date,
    status,
    CURRENT_DATE - listing_date AS days_listed
FROM properties
WHERE status = 'Available'
  AND (CURRENT_DATE - listing_date) > 90
ORDER BY days_listed DESC;