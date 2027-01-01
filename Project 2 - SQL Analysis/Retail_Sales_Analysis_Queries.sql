SELECT
    COUNT(*) AS Total_Rows,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Retail_Sales_Data;
-- Sales and profit by product category
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Retail_Sales_Data
GROUP BY Category
ORDER BY Total_Sales DESC;
-- Sales and profit by region
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Retail_Sales_Data
GROUP BY Region
ORDER BY Total_Sales DESC;
-- Sales and profit by customer segment
SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Retail_Sales_Data
GROUP BY Segment
ORDER BY Total_Sales DESC;