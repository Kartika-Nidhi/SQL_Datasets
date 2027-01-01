# Relational Data Normalization & Open-Source Curation

Transforms raw flat-file CSV datasets (such as global restaurant and commerce records) into fully normalized, third normal form (3NF) relational database structures. Establishes clean primary and foreign key mapping dependencies, validates schema integrity, and stages structured, ready-to-query datasets for open-source publication and advanced analytics.

# SQL Datasets

# 1. Superstore Dataset

The original Superstore dataset, while invaluable for analysis, is a single massive table where transaction details are mixed with customer profiles, product catalogs, and deep geographic hierarchy information. This leads to massive data redundancy and limits its utility for teaching or testing production-grade data engineering practices. This project solves those issues by decomposing the data into distinct, normalized tables connected by precise keys.

Kaggle Link: https://www.kaggle.com/datasets/kartikanidhi/superstore-database

# 2. Global Food Delivery Dataset

This release takes enriched, large-scale food delivery market observations and transforms them into a fully normalized, production-grade relational database schema.Instead of dealing with a flat CSV file, this dataset has been refactored into 8 distinct, highly structured relational tables designed to simulate real-world enterprise architectures. It bridges the gap between raw data analysis and robust database engineering, making it ideal for advanced SQL querying, relational modeling, exploratory data analysis (EDA), and machine learning pipeline development.

Kaggle Link: https://www.kaggle.com/datasets/kartikanidhi/global-food-delivery-database

# 3. Airlines Passengers Satisfaction Datset

This dataset restructures the classic Airline Passenger Satisfaction dataset into a normalized 12-table relational SQL schema (5 dimension/lookup tables, 2 core entity tables, 1 booking context table, 3 journey-stage rating tables, and 1 satisfaction outcome table).
Unlike the original single flat table used primarily for out-of-the-box classification or clustering, this normalized layout separates traveler demographics, flight operations, booking context, journey touchpoints (pre-flight, in-flight, and arrival), and survey outcomes. It is designed for practicing relational database design, writing multi-table JOIN and aggregation queries, building ETL/ELT pipelines, or assembling modular feature sets for machine learning.

Kaggle Link: https://www.kaggle.com/datasets/kartikanidhi/airlines-customer-satisfaction-sql-database


# 4. Normalized Hospital Management Database (3NF Relational Schema)

This dataset transforms raw hospital operations data into a normalized Third Normal Form (3NF) relational schema ready for SQL analytics, database design practice, and BI dashboarding.

Structured across 7 interconnected tables—services, patients, admissions, staff, staff_schedules, weekly_service_metrics, and service_events—it eliminates data redundancy and enforces clear primary-to-foreign key relationships across clinical departments, patient encounters, staffing rosters, and weekly ward performance.

Kaggle Link: https://www.kaggle.com/datasets/kartikanidhi/normalized-hospital-management-database


# 5. Normalized Global Airport Network & Connectivity Dataset

This dataset contains a normalized relational representation of global airport network data organized into four linked tables: countries, top_airlines, airports, and airport_network_metrics. It is structured for SQL analytics, network centrality exploration, geospatial visualization, and hub-classification modeling without duplicating country-level attributes across every airport record.

Kaggle Link: https://www.kaggle.com/datasets/kartikanidhi/global-airport-network-and-connectivity-dataset/data?select=airport_network