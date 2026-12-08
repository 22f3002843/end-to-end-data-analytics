USE ecommerce_salesdata;

-- =========================================================================
-- E-COMMERCE BUSINESS QUESTIONS & Answers
-- Table: ecommerce_sales | Currency: Indian Rupees (₹)
-- =========================================================================

-- 1. Which state generates the highest sales?
SELECT 
    State, 
    ROUND(SUM(Sales_Amount), 2) AS Total_Sales,
    ROUND((SUM(Sales_Amount) / (SELECT SUM(Sales_Amount) FROM ecommerce_sales) * 100), 2) AS Share_Pct
FROM ecommerce_sales
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 1;

-- Answer: The state generating the highest sales is Rajasthan, with total sales of ₹7230100.00 (14.64% share).


-- 2. Which product category is most profitable?
SELECT 
    Product_Category, 
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales_Amount) * 100), 2) AS Profit_Margin_Pct
FROM ecommerce_sales
GROUP BY Product_Category
ORDER BY Total_Profit DESC
LIMIT 1;

-- Answer: The most profitable product category is Electronics, generating a net profit of ₹1551194.98 (15.16% profit margin).


-- 3. Which products generate the highest revenue?
SELECT 
    Product_Name, 
    Product_Category,
    ROUND(SUM(Sales_Amount), 2) AS Total_Revenue
FROM ecommerce_sales
GROUP BY Product_Name, Product_Category
ORDER BY Total_Revenue DESC
LIMIT 1;

-- Answer: The product generating the highest revenue is Tablet, with total sales of ₹2205091.00


-- 4. Which payment method is used the most?
SELECT 
    Payment_Mode, 
    COUNT(*) AS Total_Orders,
    ROUND((COUNT(*) / (SELECT COUNT(*) FROM ecommerce_sales) * 100), 2) AS Order_Share_Pct
FROM ecommerce_sales
GROUP BY Payment_Mode
ORDER BY Total_Orders DESC
LIMIT 1;

-- Answer: The payment method used the most is Cash on Delivery, with a total of 3059 orders (20.39% share).


-- 5. What is the monthly sales trend?
SELECT 
    DATE_FORMAT(Order_Date, '%Y-%m') AS Month, 
    ROUND(SUM(Sales_Amount), 2) AS Total_Sales
FROM ecommerce_sales
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY Month ASC;

WITH Monthly_Sales AS (
    SELECT
        DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
        SUM(Sales_Amount) AS Total_Sales
    FROM ecommerce_sales
    GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
)
SELECT
    ROUND(AVG(Total_Sales), 2) AS Average_Monthly_Sales
FROM Monthly_Sales;

-- Answer: The monthly sales trend shows an average of ₹20,57,701.67 per month, peaking in March 2023 at ₹22,36,805.
