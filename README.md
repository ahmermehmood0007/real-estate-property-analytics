# Real Estate Property Analytics (SQL Project)

A comprehensive PostgreSQL project analyzing property listings, agents, price trends,
and customer inquiries for a real-estate-style platform (inspired by Zameen.com).
This project was built as a capstone to demonstrate the **complete SQL skill set**
required for a Data Analyst role — from database design to advanced querying,
views, and performance optimization.

## 🛠 Tools Used
- **PostgreSQL** (pgAdmin)
- SQL concepts covered: Normalization & Schema Design, Joins, Aggregations,
  Subqueries, CTEs, Window Functions, CASE WHEN, Date/Time Functions,
  String Functions, NULL Handling, Views, and Indexes

---

## 📁 Project Structure

```
Sql Files/
├── schema.sql                        -- All 5 table definitions (PK/FK relationships)
├── data_insertion.sql                -- Realistic sample data (30 properties, agents, inquiries, price history)
├── cleaning_queries.sql              -- Data cleaning: trimming names, fixing case, NULL checks
├── section_A_joins_filtering.sql     -- Basic JOINs and filtering
├── section_B_aggregations_grouping.sql -- COUNT, AVG, GROUP BY analysis
├── section_C_subqueries_ctes.sql     -- Subqueries and CTEs
├── section_D_window_functions.sql    -- RANK, LAG, partitioned rankings
├── section_E_case_when.sql           -- CASE WHEN categorization logic
├── section_F_date_time_functions.sql -- Date calculations, stale listings
├── section_G_string_null_handling.sql -- Final string cleaning + NULL price handling
├── views_and_indexes.sql             -- Views + Indexes + EXPLAIN ANALYZE
└── README.md
```

---

## 🗃 Entity Relationship (Schema Overview)

```
cities (no FK — master table)
   ↑
agents (FK: city_id → cities)
   ↑
properties (FK: city_id → cities, FK: agent_id → agents)
   ↑
inquiries (FK: property_id → properties)
price_history (FK: property_id → properties)
```

- **cities** — master list of cities (Islamabad, Rawalpindi, Lahore, Karachi)
- **agents** — real estate agents, each linked to a city
- **properties** — core table: listings with price, type, address, status, linked agent & city
- **inquiries** — customer inquiries per property (tracks interest/engagement)
- **price_history** — tracks price changes over time per property

---

## 🔑 Key Insights

1. **Rawalpindi has the highest average property price** (~PKR 25.2M), followed
   closely by Karachi (~PKR 24.3M), while Lahore has the lowest average (~PKR 21.8M)
   in this dataset.
2. **Karachi has the single most expensive property** in the dataset (a 1-Kanal
   farmhouse listed at PKR 78M), while Rawalpindi holds an equally high-value
   1-Kanal luxury house at PKR 65M.
3. **4 properties qualify as "Luxury"** (priced above PKR 40M), and all 4 are
   still marked `'Available'` — indicating luxury listings are moving slower
   than mid-range/affordable ones.
4. **11 out of 30 properties (~37%) have never received a single inquiry** —
   a potential marketing/visibility gap worth investigating for those specific
   listings.
5. **3 properties have missing price data (NULL)** — handled during cleaning
   by imputing the average price of that property's city rather than defaulting
   to zero, preserving analytical accuracy.

---

## ▶️ How to Run This Project

Run the files in PostgreSQL (via pgAdmin Query Tool) in this exact order:

1. `schema.sql` — creates all 5 tables with proper relationships
2. `data_insertion.sql` — populates the tables with sample data
3. `cleaning_queries.sql` — explores and cleans messy data (names, addresses, NULLs)
4. `section_A_joins_filtering.sql` through `section_G_string_null_handling.sql` —
   run in order (A → G) to walk through the full analysis
5. `views_and_indexes.sql` — creates reusable views and performance indexes

Each section file is self-contained and can also be run independently once the
schema and data are in place.

---

## 📌 Notes
- Data is intentionally "messy" in places (extra spaces, mixed case, NULLs) to
  reflect real-world datasets and demonstrate proper cleaning techniques.
- Index performance (Section: `views_and_indexes.sql`) is best observed on
  larger datasets — with only 30 rows, PostgreSQL may still choose a Sequential
  Scan, which is expected behavior for small tables.

---

**Author:** Ahmer Mehmood
**GitHub:** [ahmermehmood0007](https://github.com/ahmermehmood0007)
