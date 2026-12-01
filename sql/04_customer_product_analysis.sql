USE Ecommerce_Analysis;

-- 6. Top 5 Best-Selling Products

SELECT
    p.Product_ID,
    p.Product_Name,
    p.Category,
    SUM(o.Quantity) AS Units_Sold,
    ROUND(SUM(o.Sales), 2) AS Total_Revenue,
    ROUND(SUM(o.Profit), 2) AS Total_Profit
FROM Orders o
JOIN Products p
    ON o.Product_ID = p.Product_ID
GROUP BY
    p.Product_ID,
    p.Product_Name,
    p.Category
ORDER BY Total_Revenue DESC
LIMIT 5;

-- 7. Top 10 High-Value Customers

SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.City,
    COUNT(o.Order_ID) AS Total_Orders,
    ROUND(SUM(o.Sales), 2) AS Total_Spending,
    ROUND(SUM(o.Profit), 2) AS Generated_Profit
FROM Customers c
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY
    c.Customer_ID,
    c.Customer_Name,
    c.City
ORDER BY Total_Spending DESC
LIMIT 10;
