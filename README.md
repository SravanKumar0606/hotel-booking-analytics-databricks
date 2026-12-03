# Hotel Booking Analytics – End-to-End Data Engineering Project

## Project Overview

This project implements an end-to-end Hotel Booking Analytics solution using Databricks and Medallion Architecture.

The objective is to transform raw hotel booking data into clean, reliable, business-ready analytical datasets and build an interactive dashboard for hotel business performance monitoring.

## Technology Stack

- Databricks
- SQL
- Lakeflow Spark Declarative Pipelines
- Unity Catalog
- Databricks AI/BI Dashboards
- Medallion Architecture

## Project Architecture

### 1. Bronze Layer – Raw Data Ingestion

- Ingested raw hotel booking records into Databricks.
- Preserved original data and ingestion metadata.
- Loaded 1,316 records.

Table: `bronze_hotel_bookings`

### 2. Silver Layer – Data Cleaning

Performed data quality and transformation operations:

- Duplicate identification and removal.
- Missing value handling.
- Text standardization.
- Invalid record identification.
- Separation of clean and rejected records.

Tables:
- `silver_bookings_clean`
- `silver_bookings_rejected`

### 3. Gold Layer – Business Analytics

Created five analytical summary tables:

| Table | Purpose |
|---|---|
| gold_monthly_bookings | Monthly booking and revenue trends |
| gold_hotel_summary | Hotel performance analysis |
| gold_room_type_summary | Room type performance |
| gold_channel_summary | Booking channel analysis |
| gold_data_quality | Data quality reconciliation |

## Data Quality Results

| Metric | Result |
|---|---:|
| Raw Records | 1,316 |
| Unique Booking IDs | 1,290 |
| Duplicate Records | 26 |
| Clean Records | 1,269 |
| Rejected Records | 21 |
| Reconciliation Difference | 0 |
| Reconciliation Status | Passed |

Reconciliation:

`1,316 = 1,269 + 21 + 26`

## Business Insights

- Total bookings: 1,269.
- Total net revenue: ₹15,054,596.50.
- Cancelled bookings: 186.
- Completed room nights: 3,107.
- Marine Drive Suites generated the highest revenue among the hotel groups.
- Deluxe rooms generated the highest room-type revenue.
- Website generated the highest revenue among booking channels.
- Mobile App recorded the highest number of bookings.

## Dashboard Development

Developed an interactive dashboard using Databricks AI/BI Dashboards.

The dashboard contains three pages:

1. Executive Overview
2. Hotel & Room Performance
3. Booking Channels & Data Quality

Dashboard features:
- KPI cards
- Monthly revenue trends
- Monthly booking trends
- Hotel revenue comparisons
- Regional revenue analysis
- Booking channel analysis
- Data quality monitoring
- Interactive filters

## Project Outcomes

- Implemented a Bronze, Silver and Gold data architecture.
- Built data cleaning and validation workflows.
- Developed business-ready analytical tables.
- Created an interactive business intelligence dashboard.
- Practised SQL-based data transformation and analysis.

## Skills Demonstrated

Databricks | SQL | Data Cleaning | Data Transformation | Medallion Architecture | Data Quality | Business Analytics | Dashboard Development

## Author

Jangiti Sravan Kumar

B.Tech – Computer Science and Engineering (Data Science)

