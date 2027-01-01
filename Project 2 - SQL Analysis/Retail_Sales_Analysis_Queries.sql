-- Retail Sales Analysis
-- Project 2: SQL Portfolio Project

-- 1. View first 10 records
SELECT * FROM superstore LIMIT 10;

-- 2. Total Sales
SELECT SUM(Sales) AS Total_Sales
FROM superstore;

-- 3. Total Profit
SELECT SUM(Profit) AS Total_Profit
FROM superstore;

-- 4. Profit Margin
SELECT
    SUM(Profit) AS Total_Profit,
    SUM(Sales) AS Total_Sales,
    ROUND(
        CAST(SUM(Profit) AS REAL) /
        CAST(SUM(Sales) AS REAL) * 100,
        4
    ) AS Profit_Margin
FROM superstore;

-- 5. Sales by Product Category
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

-- 6. Sales by Region
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 7. Profit by Product Category
SELECT
    Category,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Total_Profit DESC;

-- 8. Sales by Year
SELECT
    SUBSTR("Order Date", -4) AS Order_Year,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore
GROUP BY Order_Year
ORDER BY Order_Year;

-- 9. Profit by Region
SELECT
    Region,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Profit DESC;

-- 10. Top Five States by Sales
SELECT
    State,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 5;

-- 11. Sales and Profit by Customer Segment
SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- 12. Number of Unique Orders
SELECT
    COUNT(DISTINCT "Order ID") AS Unique_Orders
FROM superstore;