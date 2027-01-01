# Uber Ride Booking & Performance Analytics

## Project Overview

This project focuses on analyzing Uber ride-booking data to understand booking performance, customer demand, revenue trends, and cancellation patterns.

Using Python, SQL, and Power BI, this project follows an end-to-end data analytics workflow, transforming raw ride-booking data into meaningful insights and interactive dashboards.

## Project Objectives

- Analyze overall ride-booking performance.
- Identify completed bookings and cancellation patterns.
- Understand revenue distribution across vehicle types.
- Explore ride demand based on time and location.
- Identify operational trends and business insights.
- Present findings through interactive Power BI dashboards.

## Tools & Technologies

| Category              | Tools                                  |
| --------------------- | -------------------------------------- |
| Programming           | Python                                 |
| Data Analysis         | Pandas, NumPy                          |
| Data Visualization    | Matplotlib, Seaborn                    |
| Database              | SQL, MySQL                             |
| Business Intelligence | Power BI                               |
| Data Preparation      | Power Query                     |
| Development Tools     | Jupyter Notebook, VS Code, Git, GitHub |

## Project Workflow

### 1. Data Inspection

- Examined dataset structure, dimensions, columns, and data types.
- Identified missing values and initial data-quality issues.
- Reviewed booking records and dataset consistency.

### 2. Data Quality Analysis

- Analyzed missing and inconsistent values.
- Investigated repeated Booking IDs.
- Examined data-quality issues before cleaning.

### 3. Data Cleaning

- Handled missing and inconsistent values.
- Standardized data for analysis.
- Prepared the dataset for exploratory analysis and visualization.

### 4. Exploratory Data Analysis (EDA)

- Analyzed booking status and ride completion patterns.
- Explored customer and driver cancellation trends.
- Examined revenue and vehicle-type performance.
- Analyzed ride demand across different time periods and locations.
- Created visualizations using Python.

### 5. SQL Analysis

- Performed data analysis using SQL queries.
- Analyzed booking status and cancellation trends.
- Explored revenue and vehicle-type performance.
- Investigated ride demand and booking patterns.

### 6. Power BI Dashboard Development

- Developed interactive dashboards to present business performance.
- Created visualizations for booking trends, revenue, and location-based insights.
- Used DAX measures, slicers, and interactive dashboard features.

## Key Insights

- Achieved an overall booking completion rate of approximately 62.21%.
- Driver cancellations accounted for approximately 18% of bookings.
- Auto recorded approximately 37K bookings and 11.7M in revenue.
- Ride demand peaked around 6 PM.

## Power BI Dashboard

The Power BI report contains three interactive dashboard pages.

### 1. Business Overview

Provides an overall view of booking performance and important business metrics.

### 2. Revenue and Ride Performance

Highlights revenue distribution, vehicle performance, and ride-related trends.

### 3. Ride Demand & Location Insights

Explores ride demand patterns and location-based booking insights.

## Repository Structure

```text
Uber_Project/
│
├── 1_Data_Inspection/
│   └── 1.data_inspection.ipynb
│
├── 2_Data_Quality/
│   └── 2.data_quality_analysis.ipynb
│
├── 3_Data_Cleaning/
│   └── 3.data_cleaning.ipynb
│
├── 4_EDA/
│   └── uber_ride_eda.ipynb
│
├── 5_SQL/
│   └── uber_sql_analysis.sql
│
├── 6_Power_BI/
│   └── Uber Ride Booking & Performance Analysis.pbix
│
├── Dashboard images/
│   ├── Business Overview.png
│   ├── Revenue and ride performance.png
│   └── Ride demand & location insights.png
│
└── README.md
```

## Conclusion

This project demonstrates an end-to-end data analytics process, including data inspection, data quality assessment, data cleaning, exploratory data analysis, SQL querying, and Power BI dashboard development.

It showcases how data analytics can transform ride-booking information into actionable insights that help understand business performance, revenue trends, and operational challenges.
