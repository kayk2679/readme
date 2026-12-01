-- Byte and Bite: views and ten business queries
-- Run proj_cre.sql and proj_ins.sql first, then run this file.
PRAGMA foreign_keys = ON;

-- VIEW 1: Customer order summary
DROP VIEW IF EXISTS CustomerOrderSummary;
CREATE VIEW CustomerOrderSummary AS
SELECT
    o.OrderId,
    c.CustomerName,
    e.EmployeeName,
    o.OrderDate,
    o.Status,
    SUM(od.Quantity * od.UnitPrice) AS OrderTotal
FROM orders AS o
JOIN customer AS c ON o.CustomerID = c.CustomerID
JOIN employee AS e ON o.EmployeeID = e.EmployeeID
JOIN orderdetail AS od ON o.OrderId = od.OrderId
GROUP BY o.OrderId, c.CustomerName, e.EmployeeName, o.OrderDate, o.Status;

-- VIEW 2: Reservation details
DROP VIEW IF EXISTS ReservationDetails;
CREATE VIEW ReservationDetails AS
SELECT
    r.ReservationID,
    c.CustomerName,
    r.ReservationDate,
    r.ReservationTime,
    r.PartySize,
    t.TableNumber,
    t.TableCapacity
FROM reservations AS r
JOIN customer AS c ON r.CustomerID = c.CustomerID
JOIN "tables" AS t ON r.TableID = t.TableID;

-- QUERY 1: Which customers placed orders, and which employees handled them?
SELECT c.CustomerName, o.OrderId, e.EmployeeName, o.Status
FROM customer AS c
JOIN orders AS o ON c.CustomerID = o.CustomerID
JOIN employee AS e ON o.EmployeeID = e.EmployeeID;

-- QUERY 2: What is the total cost of each order?
SELECT o.OrderId, SUM(od.Quantity * od.UnitPrice) AS TotalAmount
FROM orders AS o
JOIN orderdetail AS od ON o.OrderId = od.OrderId
GROUP BY o.OrderId;

-- QUERY 3: What is the average price of menu items?
SELECT AVG(ItemPrice) AS AverageMenuPrice
FROM menuitem;

-- QUERY 4: Which menu item has the highest price?
SELECT ItemName, ItemPrice
FROM menuitem
WHERE ItemPrice = (SELECT MAX(ItemPrice) FROM menuitem);

-- QUERY 5: How many orders has each customer placed?
SELECT c.CustomerName, COUNT(o.OrderId) AS NumberOfOrders
FROM customer AS c
LEFT JOIN orders AS o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName;

-- QUERY 6: Which customers have placed orders? (INTERSECT)
SELECT CustomerID FROM customer
INTERSECT
SELECT CustomerID FROM orders;

-- QUERY 7: How can customers and employees be displayed in one list? (UNION)
SELECT CustomerName AS PersonName, 'Customer' AS PersonType
FROM customer
UNION
SELECT EmployeeName, 'Employee'
FROM employee;

-- QUERY 8: Which menu items have fewer than 20 units in inventory?
SELECT ItemName, ItemInvQty
FROM menuitem
WHERE ItemInvQty < 20;

-- QUERY 9: Which customers have reservations, and what tables are assigned?
SELECT
    c.CustomerName,
    r.ReservationDate,
    r.ReservationTime,
    r.PartySize,
    t.TableNumber,
    t.TableCapacity
FROM reservations AS r
JOIN customer AS c ON r.CustomerID = c.CustomerID
JOIN "tables" AS t ON r.TableID = t.TableID;

-- QUERY 10: What is the restaurant's total payment revenue?
SELECT SUM(Amount) AS TotalRevenue
FROM payment;

-- Optional: inspect both views
SELECT * FROM CustomerOrderSummary;
SELECT * FROM ReservationDetails;
