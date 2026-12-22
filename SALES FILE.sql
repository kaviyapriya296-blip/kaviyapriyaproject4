SELECT * FROM sales_data.sales;
USE sales_data;

SELECT * FROM sales;

SELECT (SELECT COUNT(*) FROM sales)AS TOTAL_ROWS,
(SELECT COUNT(*) FROM  information_schema.columns
WHERE table_name='sales' AND table_schema=database())AS TOTAL_COLUMNS;

SELECT * FROM sales
WHERE ProductID IS NULL OR
'Date' IS NULL OR
CustomerID IS NULL OR
CampaignID IS NULL OR
Units IS NULL OR
Product IS NULL OR
Category IS NULL OR 
ManufacturerID IS NULL OR
Manufacturer IS NULL OR
'Unit Cost' IS NULL OR
'Unit Price' IS NULL OR
ZipCode IS NULL OR
'Email Name' IS NULL OR
City IS NULL OR
State IS NULL OR
Region IS NULL OR
District IS NULL ;

DESCRIBE sales;

#Calculate total revenue
SELECT
    SUM(Units * `Unit Price`) AS Total_Revenue
FROM sales;

#Calculate monthly revenue
SELECT
    YEAR(Date) AS Sales_Year,
    MONTH(Date) AS Sales_Month,
    SUM(Units * `Unit Price`) AS Monthly_Revenue
FROM sales
GROUP BY
    YEAR(Date),
    MONTH(Date)
ORDER BY
    Sales_Year,
    Sales_Month;