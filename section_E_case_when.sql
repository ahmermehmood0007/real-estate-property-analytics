-- =====================================================
-- STAGE 4: BUSINESS ANALYSIS
-- Project: Real Estate Property Analytics
-- Section E — CASE WHEN
-- =====================================================


-- ---------------------------------------------------
-- 15. Categorize properties: 'Affordable' (<15M),
-- 'Mid-range' (15M-40M), 'Luxury' (>40M)
-- NOTE: Boundary values (exactly 15M or 40M) must fall into
-- Mid-range. Using >= 15000000 (instead of a separate < 40000000
-- check) correctly covers both boundaries, since CASE evaluates
-- top-to-bottom and stops at the first TRUE condition.
-- ---------------------------------------------------
SELECT 
    property_id,
    title,
    price,
    CASE
        WHEN price > 40000000 THEN 'Luxury'
        WHEN price >= 15000000 THEN 'Mid-range'
        ELSE 'Affordable'
    END AS price_category
FROM properties;


-- ---------------------------------------------------
-- 16. Add a column showing 'Has Inquiries' or 'No Inquiries'
-- for each property (LEFT JOIN + CASE WHEN pattern)
-- NOTE: Properties with multiple inquiries will repeat once per
-- inquiry row here, since this is a plain LEFT JOIN. Use the
-- DISTINCT version below if one row per property is needed.
-- ---------------------------------------------------
SELECT 
    p.property_id,
    p.title,
    CASE 
        WHEN i.inquiry_id IS NOT NULL THEN 'Has Inquiries'
        ELSE 'No Inquiries'
    END AS inquiry_status
FROM properties p
LEFT JOIN inquiries i ON p.property_id = i.property_id;

-- Alternative version: one row per property (no duplicates),
-- using GROUP BY + COUNT instead of a raw JOIN
SELECT 
    p.property_id,
    p.title,
    CASE 
        WHEN COUNT(i.inquiry_id) > 0 THEN 'Has Inquiries'
        ELSE 'No Inquiries'
    END AS inquiry_status
FROM properties p
LEFT JOIN inquiries i ON p.property_id = i.property_id
GROUP BY p.property_id, p.title;