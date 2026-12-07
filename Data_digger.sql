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