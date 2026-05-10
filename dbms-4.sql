DROP DATABASE IF EXISTS Shopping_db;

CREATE DATABASE Shopping_db;

USE Shopping_db;

-- Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2)
);

-- OrderDetails Table
CREATE TABLE OrderDetails (
    OrderID INT,
    ProductID INT,
    Price DECIMAL(10,2),
    PRIMARY KEY (OrderID, ProductID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Insert Customers
INSERT INTO Customers VALUES
(1, 'Raj'),
(2, 'Amit'),
(3, 'Sneha'),
(4, 'Priya');

-- Insert Orders
INSERT INTO Orders VALUES
(103, 1),
(104, 2),
(105, 1);

-- Insert Products
INSERT INTO Products VALUES
(202, 'Mouse', 500),
(203, 'Keyboard', 1500),
(204, 'Monitor', 12000),
(205, 'Headphones', 2500),
(206, 'Printer', 8000),
(207, 'USB Drive', 700);

-- Insert Order Details
INSERT INTO OrderDetails VALUES
(103, 203, 1500),
(103, 205, 2500),
(104, 204, 12000),
(104, 207, 700),
(105, 206, 8000),
(105, 202, 500);

-- Display Tables
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Products;
SELECT * FROM OrderDetails;

-- INNER JOIN
SELECT DISTINCT c.*
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- LEFT JOIN
SELECT c.*, o.*
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- RIGHT JOIN
SELECT c.*, o.*
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- Customer with purchased products
SELECT c.CustomerName, p.ProductName, od.Price
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
JOIN OrderDetails od
ON o.OrderID = od.OrderID
JOIN Products p
ON od.ProductID = p.ProductID;

-- Products with price > 5000
SELECT c.CustomerName, p.ProductName, od.Price
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
JOIN OrderDetails od
ON o.OrderID = od.OrderID
JOIN Products p
ON od.ProductID = p.ProductID
WHERE od.Price > 5000;

-- Count total orders by customer
SELECT c.CustomerName,
COUNT(o.OrderID) AS Total_Orders
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName;

-- Total purchase amount by customer
SELECT c.CustomerName,
SUM(od.Price) AS Total_Amount
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
JOIN OrderDetails od
ON o.OrderID = od.OrderID
GROUP BY c.CustomerID, c.CustomerName;

-- Highest purchase amount by customer
SELECT c.CustomerName,
MAX(od.Price) AS Highest_Amount
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
JOIN OrderDetails od
ON o.OrderID = od.OrderID
GROUP BY c.CustomerID, c.CustomerName;

-- Customers with no orders
SELECT *
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL;