USE Ecommerce_Analysis;

-- 8. Check Invalid Customer IDs

SELECT COUNT(*) AS Invalid_Customer_IDs
FROM Orders o
LEFT JOIN Customers c
    ON o.Customer_ID = c.Customer_ID
WHERE c.Customer_ID IS NULL;

-- 9. Check Invalid Product IDs

SELECT COUNT(*) AS Invalid_Product_IDs
FROM Orders o
LEFT JOIN Products p
    ON o.Product_ID = p.Product_ID
WHERE p.Product_ID IS NULL;

-- 10. Check Invalid Quantity, Sales and Profit

SELECT
    SUM(CASE WHEN Quantity <= 0 THEN 1 ELSE 0 END) AS Invalid_Quantity,
    SUM(CASE WHEN Sales <= 0 THEN 1 ELSE 0 END) AS Invalid_Sales,
    SUM(CASE WHEN Profit < 0 THEN 1 ELSE 0 END) AS Negative_Profit
FROM Orders;

-- 11. Check Duplicate Orders

SELECT
    COUNT(*) AS Total_Orders,
    COUNT(DISTINCT Order_ID) AS Unique_Orders,
    COUNT(*) - COUNT(DISTINCT Order_ID) AS Duplicate_Orders
FROM Orders;
