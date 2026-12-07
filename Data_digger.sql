-- =====================================================
-- Data Digger: a small E-Commerce database in MySQL
-- Tables: Customers, Orders, Products, OrderDetails
-- Run this whole file top to bottom in MySQL Workbench
-- =====================================================

-- Start clean every time, so the script can be re-run without errors.
-- (Careful: this wipes any old database called data_digger.)
DROP DATABASE IF EXISTS data_digger;
CREATE DATABASE data_digger;
USE data_digger;


-- =====================================================
-- STEP 1: BUILD THE TABLES
-- =====================================================

-- Customers: one row per person who shops with us
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,   -- MySQL hands out 1, 2, 3... for us
    Name       VARCHAR(50)  NOT NULL,
    Email      VARCHAR(60)  NOT NULL UNIQUE,     -- no two customers can share an email
    Address    VARCHAR(100) NOT NULL
);

-- Orders: one row per purchase, linked to the customer who made it
CREATE TABLE Orders (
    OrderID     INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID  INT NOT NULL,
    OrderDate   DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)   -- must be a real customer
);

-- Products: what the store sells and how many are left
CREATE TABLE Products (
    ProductID   INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(50)   NOT NULL,
    Price       DECIMAL(10,2) NOT NULL,
    Stock       INT NOT NULL
);

-- OrderDetails: the items inside each order (one order can have many items)
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID       INT NOT NULL,
    ProductID     INT NOT NULL,
    Quantity      INT NOT NULL,
    SubTotal      DECIMAL(10,2) NOT NULL,        -- Quantity x Price
    -- if an order is deleted, its items are cleaned up automatically
    FOREIGN KEY (OrderID)   REFERENCES Orders(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);


-- =====================================================
-- STEP 2: FILL THEM WITH SAMPLE DATA
-- Parent tables first, so the foreign keys always find their match
-- =====================================================

-- Customers (two Alices, so the "find Alice" query returns more than one row)
INSERT INTO Customers (Name, Email, Address) VALUES
('Alice',        'alice.m@example.com',  '14 Rose Lane, Surat'),
('Karan Joshi',  'karan.j@example.com',  '7 Lake View Road, Pune'),
('Meera Nair',   'meera.n@example.com',  '32 Marine Drive, Kochi'),
('Alice',        'alice.k@example.com',  '5 Hill Street, Shimla'),
('Dev Patel',    'dev.p@example.com',    '81 Ring Road, Rajkot');

-- Products (the Phone Charger is out of stock on purpose)
INSERT INTO Products (ProductName, Price, Stock) VALUES
('Bluetooth Speaker', 1299.00, 40),
('Water Bottle',       349.00, 120),
('Backpack',           899.00, 25),
('Smart Watch',       2999.00, 10),
('Desk Lamp',          599.00, 60),
('Notebook Pack',      149.00, 200),
('Phone Charger',      499.00, 0);

-- Orders (dates are counted back from today, so "last 30 days" always has data)
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, DATE_SUB(CURDATE(), INTERVAL 3 DAY),  1746.00),
(2, DATE_SUB(CURDATE(), INTERVAL 12 DAY), 1248.00),
(3, DATE_SUB(CURDATE(), INTERVAL 25 DAY), 2999.00),
(1, DATE_SUB(CURDATE(), INTERVAL 40 DAY), 1198.00),
(4, DATE_SUB(CURDATE(), INTERVAL 70 DAY), 1047.00);

-- Order items (SubTotal is just Quantity x Price)
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SubTotal) VALUES
(1, 1, 1, 1299.00),   -- order 1: 1 speaker
(1, 6, 3, 447.00),    -- order 1: 3 notebook packs
(2, 3, 1, 899.00),    -- order 2: 1 backpack
(2, 2, 1, 349.00),    -- order 2: 1 water bottle
(3, 4, 1, 2999.00),   -- order 3: 1 smart watch
(4, 5, 2, 1198.00),   -- order 4: 2 desk lamps
(5, 2, 3, 1047.00);   -- order 5: 3 water bottles


-- =====================================================
-- STEP 3: CUSTOMER QUERIES (read and update)
-- =====================================================

-- See everyone
SELECT * FROM Customers;

-- Meera moved, so give her a new address
UPDATE Customers
SET Address = '90 Beach Road, Goa'
WHERE CustomerID = 3;

-- Find every customer named Alice
SELECT * FROM Customers
WHERE Name = 'Alice';


-- =====================================================
-- STEP 4: ORDER QUERIES (read and update)
-- =====================================================

-- Everything customer 1 has ordered
SELECT * FROM Orders
WHERE CustomerID = 1;

-- Order 2 had a price correction, so fix its total
UPDATE Orders
SET TotalAmount = 1298.00
WHERE OrderID = 2;

-- Orders from the past 30 days
SELECT * FROM Orders
WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

-- Biggest, smallest and average order, all in one result
SELECT
    MAX(TotalAmount) AS HighestOrder,
    MIN(TotalAmount) AS LowestOrder,
    AVG(TotalAmount) AS AverageOrder
FROM Orders;


-- =====================================================
-- STEP 5: PRODUCT QUERIES (read and update)
-- =====================================================

-- Whole catalogue, priciest first
SELECT * FROM Products
ORDER BY Price DESC;

-- The Water Bottle got a price hike
UPDATE Products
SET Price = 399.00
WHERE ProductID = 2;

-- Mid-range products: Rs.500 to Rs.2000
SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

-- Priciest and cheapest price in the store
SELECT
    MAX(Price) AS MostExpensive,
    MIN(Price) AS Cheapest
FROM Products;

-- Which product actually costs the most / the least (names, not just numbers)
SELECT ProductName, Price FROM Products
WHERE Price = (SELECT MAX(Price) FROM Products)
   OR Price = (SELECT MIN(Price) FROM Products);


-- =====================================================
-- STEP 6: ORDER DETAIL QUERIES (read only)
-- =====================================================

-- What was in order 1?
SELECT * FROM OrderDetails
WHERE OrderID = 1;

-- Total money the store has made
SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;

-- Top 3 best sellers by number of units (joined with Products to show names)
SELECT p.ProductName, SUM(od.Quantity) AS UnitsSold
FROM OrderDetails od
JOIN Products p ON p.ProductID = od.ProductID
GROUP BY p.ProductName
ORDER BY UnitsSold DESC
LIMIT 3;

-- How many order lines include the Water Bottle (product 2)?
SELECT COUNT(*) AS TimesSold
FROM OrderDetails
WHERE ProductID = 2;


-- =====================================================
-- STEP 7: DELETE QUERIES (saved for last on purpose)
-- Running these at the end means they don't change the
-- results of the queries above.
-- =====================================================

-- Dev never ordered anything, so he can be removed safely
DELETE FROM Customers
WHERE CustomerID = 5;

-- Remove order 5 (its items disappear too, thanks to CASCADE)
DELETE FROM Orders
WHERE OrderID = 5;

-- Drop anything we can't sell right now
DELETE FROM Products
WHERE Stock = 0;

-- Quick check that the deletes worked
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;
SELECT * FROM Products;