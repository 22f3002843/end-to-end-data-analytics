USE retail_analysis;

-- BUSINESS QUESTION 1:
-- Which geographical region generates the highest total sales?

SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales
GROUP BY Region
ORDER BY Total_Sales DESC;

-- ANSWER:
-- The region generating the highest sales is: West
-- Total sales generated: 3597549.41

-- BUSINESS QUESTION 2:
-- Which product category is the most profitable?

SELECT
    Product_Category,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM retail_sales
GROUP BY Product_Category
ORDER BY Total_Profit DESC;

-- ANSWER:
-- The most profitable product category is: Technology
-- Total profit generated: 886313.52

-- BUSINESS QUESTION 3:
-- Which individual products generate the highest revenue?

SELECT
    Product_Name,
    ROUND(SUM(Sales), 2) AS Total_Revenue
FROM retail_sales
GROUP BY Product_Name
ORDER BY Total_Revenue DESC
LIMIT 10;

-- ANSWER:
-- The highest-revenue product is: Global Troy Executive Leather Low-Back Tilter
-- Revenue generated: 275941.52

-- BUSINESS QUESTION 4:
-- Which customer segment contributes the highest total profit?

SELECT
    Customer_Segment,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM retail_sales
GROUP BY Customer_Segment
ORDER BY Total_Profit DESC;

-- ANSWER:
-- The most profitable customer segment is: Corporate
-- Total profit contributed: 599746.00

-- BUSINESS QUESTION 5:
-- What is the monthly sales trend?

SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Sales_Month,
    ROUND(SUM(Sales), 2) AS Monthly_Sales
FROM retail_sales
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY Sales_Month ASC;

-- ANSWER:
-- The month with the highest sales is: April 2009
-- The month with the lowest sales is: August 2012
-- Highest Monthly Sales is : 439218.82
-- Overall monthly sales trend: Monthly sales fluctuated throughout the four-year period, with no consistent month-on-month growth pattern. 
-- There were occasional sales spikes, particularly in September 2010 and February 2012, indicating variations in monthly sales performance.