USE Ecommerce_Analysis;

-- 1. Overall Business Performance

SELECT
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity_Sold,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(AVG(Sales), 2) AS Average_Order_Value
FROM Orders;

-- 2. Monthly Sales Analysis

SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
    COUNT(Order_ID) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Monthly_Revenue,
    ROUND(SUM(Profit), 2) AS Monthly_Profit
FROM Orders
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY Month;

-- 3. Highest Revenue Month

SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
    ROUND(SUM(Sales), 2) AS Monthly_Revenue
FROM Orders
GROUP BY Month
ORDER BY Monthly_Revenue DESC
LIMIT 1;

-- 4. Category-wise Sales Analysis

SELECT
    p.Category,
    COUNT(o.Order_ID) AS Total_Orders,
    SUM(o.Quantity) AS Units_Sold,
    ROUND(SUM(o.Sales), 2) AS Total_Revenue,
    ROUND(SUM(o.Profit), 2) AS Total_Profit
FROM Orders o
JOIN Products p
    ON o.Product_ID = p.Product_ID
GROUP BY p.Category
ORDER BY Total_Revenue DESC;

-- 5. Region-wise Sales Analysis

SELECT
    Region,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Orders
GROUP BY Region
ORDER BY Total_Revenue DESC;
