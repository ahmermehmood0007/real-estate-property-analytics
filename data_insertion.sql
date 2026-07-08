-- =====================================================
-- STAGE 2: DATA INSERTION
-- Project: Real Estate Property Analytics
-- Purpose: Populate all 5 tables with realistic (intentionally
-- messy) data for cleaning + analysis practice
--
-- Run order: cities -> agents -> properties -> inquiries -> price_history
-- =====================================================


-- ---------------------------------------------------
-- Insert data into: cities  (4 rows)
-- ---------------------------------------------------
INSERT INTO cities (city_name, province) VALUES
('Islamabad', 'Federal'),
('Rawalpindi', 'Punjab'),
('Lahore', 'Punjab'),
('Karachi', 'Sindh');


-- ---------------------------------------------------
-- Insert data into: agents  (6 rows)
-- Note: Names intentionally messy (extra spaces, mixed case)
-- for String Function cleaning practice (see Stage 3)
-- ---------------------------------------------------
INSERT INTO agents (agent_name, phone, email, city_id, join_date) VALUES
('  ahmer KHAN  ', '0300-1112223', 'ahmerkhan@gmail.com', 1, '2023-01-15'),
('sara Ali', '0321-2223334', 'sara.ali@yahoo.com', 2, '2022-06-10'),
('BILAL Hassan', '0333-3334445', 'bilal_hassan@outlook.com', 1, '2023-03-20'),
('Ayesha  Noor', '0345-4445556', 'ayesha.noor@gmail.com', 3, '2021-11-05'),
('Zain Abbas', '0312-5556667', 'zain.abbas@gmail.com', 4, '2024-02-01'),
('Hina  Raza', '0334-6667778', 'hina.raza@yahoo.com', 2, '2022-09-18');


-- ---------------------------------------------------
-- Insert data into: properties  (30 rows)
-- Note: Intentionally messy addresses (string function practice),
-- some NULL prices/bedrooms (NULL handling practice),
-- mixed date ranges (date function practice)
-- ---------------------------------------------------
INSERT INTO properties
(title, property_type, city_id, sector_address, area_marla, bedrooms, price, listing_date, status, agent_id)
VALUES
('5 Marla Modern House', 'House', 1, 'Street 4, Sector F-10, Islamabad', 5, 3, 18500000, '2025-11-10', 'Available', 1),
('10 Marla Corner House', 'House', 1, 'Plot 22, Sector F-11, Islamabad', 10, 5, 35000000, '2025-10-05', 'Sold', 3),
('3 Bed Apartment', 'Apartment', 1, 'Block C, Sector G-9, Islamabad', 4, 3, NULL, '2026-01-15', 'Available', 1),
('1 Kanal Luxury House', 'House', 2, 'Street 12, Bahria Town, Rawalpindi', 20, 6, 65000000, '2025-09-20', 'Available', 2),
('Commercial Plot', 'Plot', 2, 'Main Road, Satellite Town, Rawalpindi', 8, NULL, 22000000, '2025-12-01', 'Available', 6),
('7 Marla House', 'House', 2, 'Chaklala Scheme 3, Rawalpindi', 7, 4, 15500000, '2026-02-10', 'Sold', 6),
('5 Marla Plot', 'Plot', 3, 'Block A, DHA Phase 5, Lahore', 5, NULL, 12000000, '2025-08-14', 'Available', 4),
('2 Bed Apartment', 'Apartment', 3, 'Gulberg III, Lahore', 3, 2, 9500000, '2026-01-02', 'Rented', 4),
('10 Marla House', 'House', 3, 'Model Town, Lahore', 10, 5, NULL, '2025-07-19', 'Available', 4),
('1 Kanal Farmhouse', 'House', 4, 'DHA Phase 8, Karachi', 20, 6, 78000000, '2025-06-25', 'Available', 5),
('Studio Apartment', 'Apartment', 4, 'Clifton Block 5, Karachi', 2, 1, 6500000, '2026-02-20', 'Available', 5),
('Commercial Shop', 'Commercial', 4, 'Tariq Road, Karachi', 1, NULL, 8500000, '2025-11-30', 'Sold', 5),
('5 Marla House', 'House', 1, '  Sector I-8, Islamabad  ', 5, 3, 16500000, '2026-03-01', 'Available', 3),
('8 Marla House', 'House', 1, 'Sector E-11, ISLAMABAD', 8, 4, 24000000, '2025-05-12', 'Available', 1),
('Penthouse', 'Apartment', 2, 'Bahria Town Phase 4, rawalpindi', 6, 4, 42000000, '2026-01-28', 'Available', 2),
('4 Marla House', 'House', 2, 'Adiala Road, Rawalpindi', 4, 2, 9800000, '2025-10-18', 'Sold', 6),
('12 Marla House', 'House', 3, 'Johar Town, Lahore', 12, 5, 28000000, '2025-09-05', 'Available', 4),
('Office Space', 'Commercial', 3, 'MM Alam Road, Lahore', 3, NULL, 15000000, '2026-02-01', 'Available', 4),
('6 Marla House', 'House', 4, 'North Nazimabad, Karachi', 6, 3, 13500000, '2025-08-22', 'Rented', 5),
('Warehouse', 'Commercial', 4, 'SITE Area, Karachi', 15, NULL, 32000000, '2025-12-10', 'Available', 5),
('5 Marla House', 'House', 1, 'Sector G-13, Islamabad', 5, 3, 17000000, '2026-03-10', 'Available', 3),
('10 Marla Plot', 'Plot', 1, 'Sector D-12, Islamabad', 10, NULL, 26000000, '2025-11-25', 'Available', 1),
('3 Bed Apartment', 'Apartment', 2, 'Askari 14, Rawalpindi', 4, 3, 19500000, '2026-01-08', 'Sold', 2),
('7 Marla House', 'House', 2, 'Gulraiz Housing Scheme, Rawalpindi', 7, 4, 14500000, '2025-07-30', 'Available', 6),
('1 Kanal House', 'House', 3, 'DHA Phase 6, Lahore', 20, 6, 55000000, '2025-06-15', 'Available', 4),
('5 Marla Plot', 'Plot', 3, 'Bahria Town, Lahore', 5, NULL, 11000000, '2026-02-14', 'Available', 4),
('2 Bed Apartment', 'Apartment', 4, 'Gulshan-e-Iqbal, Karachi', 3, 2, 10500000, '2025-09-28', 'Available', 5),
('9 Marla House', 'House', 4, 'Malir Cantt, Karachi', 9, 4, 21000000, '2025-10-30', 'Sold', 5),
('Commercial Plot', 'Plot', 1, 'Blue Area, Islamabad', 6, NULL, NULL, '2026-03-05', 'Available', 1),
('6 Marla House', 'House', 2, '   Westridge, Rawalpindi', 6, 3, 13000000, '2025-08-08', 'Available', 6);


-- ---------------------------------------------------
-- Insert data into: inquiries  (25 rows)
-- Note: Multiple inquiries per property = good for funnel analysis
-- ---------------------------------------------------
INSERT INTO inquiries (property_id, customer_name, customer_phone, inquiry_date, inquiry_type) VALUES
(1, 'Kamran Sheikh', '0300-1234567', '2025-11-12', 'Call'),
(1, 'Nadia Malik', '0321-2345678', '2025-11-15', 'Visit'),
(2, 'Faisal Iqbal', '0333-3456789', '2025-10-08', 'Online'),
(2, 'Sana Tariq', '0345-4567890', '2025-10-10', 'Visit'),
(2, 'Waqas Ahmed', '0312-5678901', '2025-10-20', 'Call'),
(4, 'Rabia Hussain', '0334-6789012', '2025-09-22', 'Visit'),
(5, 'Imran Baig', '0300-7890123', '2025-12-03', 'Call'),
(6, 'Sadia Yousaf', '0321-8901234', '2026-02-12', 'Online'),
(6, 'Adnan Malik', '0333-9012345', '2026-02-15', 'Visit'),
(8, 'Mehwish Khalid', '0345-0123456', '2026-01-05', 'Call'),
(10, 'Junaid Aslam', '0312-1234567', '2025-06-28', 'Visit'),
(10, 'Farah Naz', '0334-2345678', '2025-07-02', 'Call'),
(11, 'Tahir Mehmood', '0300-3456789', '2026-02-22', 'Online'),
(13, 'Hassan Raza', '0321-4567890', '2026-03-05', 'Visit'),
(14, 'Aliya Siddiqui', '0333-5678901', '2025-05-15', 'Call'),
(15, 'Bilal Chaudhry', '0345-6789012', '2026-02-01', 'Visit'),
(16, 'Mariam Fatima', '0312-7890123', '2025-10-20', 'Call'),
(17, 'Usman Ghani', '0334-8901234', '2025-09-08', 'Online'),
(19, 'Zara Khan', '0300-9012345', '2025-08-25', 'Visit'),
(21, 'Danish Elahi', '0321-0123456', '2026-03-12', 'Call'),
(23, 'Hira Saleem', '0333-1234567', '2026-01-10', 'Visit'),
(23, 'Omar Farooq', '0345-2345678', '2026-01-12', 'Call'),
(26, 'Nida Aftab', '0312-3456789', '2025-06-18', 'Online'),
(28, 'Shahzad Khan', '0334-4567890', '2025-11-02', 'Visit'),
(29, 'Saima Riaz', '0300-5678901', '2026-03-08', 'Call');


-- ---------------------------------------------------
-- Insert data into: price_history  (10 rows)
-- Note: Property_id 2 has TWO price changes (39M->37M, then 37M->35M)
-- Good for LAG/LEAD window function practice later
-- ---------------------------------------------------
INSERT INTO price_history (property_id, old_price, new_price, change_date) VALUES
(2, 37000000, 35000000, '2025-09-15'),
(6, 16500000, 15500000, '2026-01-20'),
(9, 19000000, NULL, '2025-08-01'),
(12, 9000000, 8500000, '2025-11-10'),
(15, 44000000, 42000000, '2025-12-20'),
(16, 10500000, 9800000, '2025-09-25'),
(20, 34000000, 32000000, '2025-11-15'),
(23, 21000000, 19500000, '2025-12-01'),
(29, 23000000, 21000000, '2025-10-10'),
(2, 39000000, 37000000, '2025-08-01');


-- ---------------------------------------------------
-- Verification: confirm all tables populated correctly
-- ---------------------------------------------------
SELECT * FROM cities;
SELECT * FROM agents;
SELECT * FROM properties;
SELECT COUNT(*) FROM properties;      -- should be 30

SELECT * FROM inquiries;
SELECT COUNT(*) FROM inquiries;       -- should be 25

SELECT * FROM price_history;
SELECT COUNT(*) FROM price_history;   -- should be 10