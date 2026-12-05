
-- ==========================================
-- DATA DIGGER
-- E-Commerce Store Database Project
-- ==========================================


-- CREATE DATABASE

CREATE DATABASE DataDigger;

USE DataDigger;


--  CUSTOMERS TABLE

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(100)
);

-- Insert 5 Sample Customers

INSERT INTO Customers VALUES
(1, 'Alice', 'alice@gmail.com', 'Surat'),
(2, 'Bob', 'bob@gmail.com', 'Ahmedabad'),
(3, 'Charlie', 'charlie@gmail.com', 'Vadodara'),
(4, 'David', 'david@gmail.com', 'Rajkot'),
(5, 'Emma', 'emma@gmail.com', 'Junagadh');

-- Retrieve all customer details

SELECT * FROM Customers;

-- Update a customer's address

UPDATE Customers
SET Address = 'Mumbai'
WHERE CustomerID = 1;

-- Display customers whose name is Alice

SELECT * FROM Customers
WHERE Name = 'Alice';


--  ORDERS TABLE

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
    ON DELETE CASCADE
);

-- Insert 5 Sample Orders

INSERT INTO Orders VALUES
(101, 1, CURDATE(), 2500),
(102, 2, DATE_SUB(CURDATE(), INTERVAL 5 DAY), 1400),
(103, 1, DATE_SUB(CURDATE(), INTERVAL 20 DAY), 3600),
(104, 3, DATE_SUB(CURDATE(), INTERVAL 40 DAY), 12000),
(105, 4, DATE_SUB(CURDATE(), INTERVAL 60 DAY), 55000);

-- Retrieve all orders

SELECT * FROM Orders;

-- Retrieve orders made by a specific customer

SELECT * FROM Orders
WHERE CustomerID = 1;

-- Update an order's total amount

UPDATE Orders
SET TotalAmount = 1500
WHERE OrderID = 102;

-- Retrieve orders placed in the last 30 days

SELECT * FROM Orders
WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

-- Find highest, lowest and average order amount

SELECT
MAX(TotalAmount) AS Highest_Amount,
MIN(TotalAmount) AS Lowest_Amount,
AVG(TotalAmount) AS Average_Amount
FROM Orders;

--  PRODUCTS TABLE

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

-- Insert 5 Sample Products

INSERT INTO Products VALUES
(201, 'Laptop', 55000, 10),
(202, 'Mouse', 700, 50),
(203, 'Keyboard', 1800, 30),
(204, 'Monitor', 12000, 15),
(205, 'Pen Drive', 500, 0);

-- Retrieve all products

SELECT * FROM Products;

-- Retrieve products in descending order of price

SELECT * FROM Products
ORDER BY Price DESC;

-- Update the price of a specific product

UPDATE Products
SET Price = 750
WHERE ProductID = 202;

-- Retrieve products whose price is between 500 and 2000

SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

-- Find the most expensive product

SELECT * FROM Products
WHERE Price = (SELECT MAX(Price) FROM Products);

-- Find the cheapest product

SELECT * FROM Products
WHERE Price = (SELECT MIN(Price) FROM Products);

--  ORDERDETAILS TABLE


CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID)
    ON DELETE CASCADE,

    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID)
);

-- Insert 6 Sample Records

INSERT INTO OrderDetails VALUES
(1, 101, 202, 1, 700),
(2, 101, 203, 1, 1800),
(3, 102, 202, 2, 1400),
(4, 103, 203, 2, 3600),
(5, 104, 204, 1, 12000),
(6, 105, 201, 1, 55000);

-- Retrieve all order details

SELECT * FROM OrderDetails;

-- Retrieve details for a specific order

SELECT * FROM OrderDetails
WHERE OrderID = 101;

-- Calculate total revenue using SUM()

SELECT SUM(TotalAmount) AS Total_Revenue
FROM Orders;

-- Retrieve top 3 most ordered products

SELECT
Products.ProductID,
Products.ProductName,
SUM(OrderDetails.Quantity) AS Total_Quantity
FROM Products
JOIN OrderDetails
ON Products.ProductID = OrderDetails.ProductID
GROUP BY Products.ProductID, Products.ProductName
ORDER BY Total_Quantity DESC
LIMIT 3;


SELECT COUNT(*) AS Total_Times_Sold
FROM OrderDetails
WHERE ProductID = 202;

--  DELETE OPERATIONS


-- Delete a customer using CustomerID

DELETE FROM Customers
WHERE CustomerID = 5;

-- Delete an order using OrderID

DELETE FROM Orders
WHERE OrderID = 105;

-- Delete a product if it is out of stock

DELETE FROM Products
WHERE Stock = 0;

-- DISPLAY FINAL TABLES


SHOW TABLES;

SELECT * FROM Customers;

SELECT * FROM Orders;

SELECT * FROM Products;

SELECT * FROM OrderDetails;


