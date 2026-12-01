-- AI-Assisted E-commerce Sales Analysis
-- Database and Table Creation

CREATE DATABASE IF NOT EXISTS Ecommerce_Analysis;

USE Ecommerce_Analysis;

-- 1. Customers Table

CREATE TABLE IF NOT EXISTS Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Email VARCHAR(150),
    City VARCHAR(50),
    Age INT,
    Phone VARCHAR(20)
);

-- 2. Products Table

CREATE TABLE IF NOT EXISTS Products (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Unit_Price DECIMAL(10,2)
);

-- 3. Orders Table

CREATE TABLE IF NOT EXISTS Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Product_ID INT,
    Quantity INT,
    Sales DECIMAL(12,2),
    Profit DECIMAL(12,2),
    Order_Date DATE,
    Region VARCHAR(50),

    FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID),

    FOREIGN KEY (Product_ID)
        REFERENCES Products(Product_ID)
);
