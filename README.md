Sales Trend Analysis Using Aggregations
----------------------------------------
1. Project Overview

Sales Trend Analysis is a SQL-based data analysis project that focuses on analyzing monthly sales revenue and sales volume using SQL aggregate functions.

The project uses sales transaction data to identify monthly sales trends, calculate total revenue, and find the top-performing months.

2. Objective

Analyze monthly sales revenue.

Calculate monthly sales volume.

Group sales data by year and month.

Identify the top 3 months based on revenue.

Understand SQL aggregate functions and grouping operations.

3. Tools & Technologies

MySQL Workbench

SQL

GitHub

CSV Dataset

4. Dataset Description

Dataset Name: Sales.csv

Total Records: 675,368

Total Columns: 19

Date Range: January 2011 – June 2016

The dataset contains the following columns:

ProductID

Date

CustomerID

CampaignID

Units

Product

Category

Segment

ManufacturerID

Manufacturer

Unit Cost

Unit Price

ZipCode

Email Name

City

State

Region

District

Country

5. Data Preparation

The following activities were performed:

Imported the CSV dataset into MySQL Workbench.

Checked the total number of rows and columns.

Examined the dataset structure using DESCRIBE.

Checked missing values using IS NULL.

Verified the data types of important columns.

6. SQL Concepts Used

SQL Function

Purpose

COUNT()

Counts records

SUM()

Calculates total revenue

YEAR()

Extracts year

MONTH()

Extracts month

GROUP BY

Groups records

ORDER BY

Sorts results

LIMIT

Restricts the output

IS NULL

Checks missing values

7. Analysis Performed

A. Total Sales Revenue

Calculated total revenue using:

Revenue = Units × Unit Price

B. Monthly Revenue Analysis

Grouped sales records by year and month and calculated monthly revenue using SUM().

C. Monthly Sales Volume

Used COUNT(*) to calculate the number of sales records for each month.

Note: The dataset does not contain an OrderID column. Therefore, the analysis uses sales record count instead of distinct order count.

D. Monthly Revenue and Sales Volume

Combined monthly revenue and sales volume into a single SQL query.

E. Top 3 Sales Months

Identified the three months with the highest sales revenue using ORDER BY DESC and LIMIT 3.

8. Key SQL Query

SELECT
    YEAR(Date) AS Sales_Year,
    MONTH(Date) AS Sales_Month,
    SUM(Units * `Unit Price`) AS Monthly_Revenue,
    COUNT(*) AS Sales_Volume
FROM sales
GROUP BY
    YEAR(Date),
    MONTH(Date)
ORDER BY
    Sales_Year,
    Sales_Month;

9. Key Learnings

Learned how to perform SQL aggregations.

Understood GROUP BY and ORDER BY.

Practiced extracting month and year from date columns.

Learned to calculate monthly revenue.

Understood the difference between COUNT(*) and COUNT(DISTINCT).

Analyzed sales trends using SQL queries.

10. Conclusion

This project helped develop practical SQL skills in sales data analysis. By using aggregate functions, date extraction, and grouping operations, monthly revenue and sales volume were analyzed to understand sales trends and identify the top-performing months.
