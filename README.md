# Cafe-Sales-Performance-Dashboard
End-to-end analysis of cafe sales using SQL for data cleaning and Power BI for visualization.
# Cafe Sales Performance & Insights Dashboard
## Project Overview
This project analyzes 9,000+ rows of cafe transaction data to identify revenue trends and operational bottlenecks.

## The Challenge (Data Cleaning)
The raw dataset was highly "noisy":

49% Missing Dates: Handled via SQL filtering and DAX date-logic.

Data Type Mismatches: Converted currency and quantity strings into numeric values for calculation.

Alphabetical Sorting: Resolved "Day of Week" sorting issues using custom DAX Day_Number columns.

## Tech Stack
SQL: Data cleaning and initial aggregation.

Power BI: Data modeling, DAX (Data Analysis Expressions), and Visualization.

## Key Insights
Identified a 16.99% revenue dip month-over-month.

Discovered that Salads are the primary revenue driver despite high volume in coffee sales.

Determined that Thursday is the peak traffic day with over 1,200 transactions.
![Dashboard Screenshot](Cafe Sale dashboard.pbix.png)
