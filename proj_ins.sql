-- Byte and Bite: sample-data insertion script
-- Run proj_cre.sql first, then run this file.

PRAGMA foreign_keys = ON;

INSERT INTO customer (CustomerID, CustomerName, CustomerPhone, CustomerEmail) VALUES
(1, 'Jon Snow', '443-665-2383', 'jon@gmail.com'),
(2, 'Jerry Spring', '202-224-8968', 'jerryspring@yahoo.com'),
(3, 'Bob Barnard', '123-456-7890', 'bobbarn@gmail.com'),
(4, 'Walter White', '240-776-1285', 'waltwhi@outlook.com'),
(5, 'Hank Smith', '202-112-2291', 'hanks@gmail.com'),
(6, 'Bobby Boy', '443-896-6005', 'bobboy@gmail.com');

INSERT INTO employee (EmployeeID, EmployeeName, EmployeePhone, EmployeeRole) VALUES
(1, 'Alex Morgan', '4105550101', 'Manager'),
(2, 'Jamie Lee', '4105550102', 'Server'),
(3, 'Chris Brown', '4105550103', 'Chef'),
(4, 'Taylor Smith', '4105550104', 'Server'),
(5, 'Jordan Davis', '4105550105', 'Cashier'),
(6, 'Riley James', '4105550106', 'Chef');

INSERT INTO menuitem (MenuItemID, ItemName, ItemDescription, ItemPrice, ItemInvQty) VALUES
(1, 'Classic Burger', 'Classic restaurant burger', 12.99, 30),
(2, 'Chicken Alfredo', 'Chicken with Alfredo pasta', 16.50, 25),
(3, 'Caesar Salad', 'Caesar salad', 9.99, 20),
(4, 'Margherita Pizza', 'Margherita pizza', 14.99, 15),
(5, 'French Fries', 'Side of French fries', 4.99, 40),
(6, 'Chocolate Cake', 'Slice of chocolate cake', 6.99, 12);

INSERT INTO "tables" (TableID, TableNumber, TableCapacity, TableAvailibilityStatus) VALUES
(1, 1, 2, 1),
(2, 2, 4, 1),
(3, 3, 4, 1),
(4, 4, 6, 1),
(5, 5, 2, 1),
(6, 6, 8, 1);

INSERT INTO orders (OrderId, CustomerID, EmployeeID, OrderDate, Status) VALUES
(1, 1, 2, '2026-11-25', 'Completed'),
(2, 2, 4, '2026-11-26', 'Completed'),
(3, 3, 2, '2026-11-27', 'Completed'),
(4, 4, 1, '2026-11-28', 'In Progress'),
(5, 5, 5, '2026-11-29', 'Completed'),
(6, 6, 4, '2026-11-30', 'Pending');

INSERT INTO orderdetail (OrderDetailID, OrderId, MenuItemID, Quantity, UnitPrice) VALUES
(1, 1, 1, 2, 12.99),
(2, 2, 2, 1, 16.50),
(3, 3, 3, 2, 9.99),
(4, 4, 4, 1, 14.99),
(5, 5, 5, 3, 4.99),
(6, 6, 6, 1, 6.99);

INSERT INTO payment (PaymentID, Amount, PaymentDate, PaymentMethod, OrderID, EmployeeID) VALUES
(1, 25.98, '2026-11-25', 'Credit Card', 1, 2),
(2, 16.50, '2026-11-26', 'Cash', 2, 4),
(3, 19.98, '2026-11-27', 'Debit Card', 3, 2),
(4, 14.99, '2026-11-28', 'Credit Card', 4, 1),
(5, 14.97, '2026-11-29', 'Cash', 5, 5),
(6, 6.99, '2026-11-30', 'Debit Card', 6, 4);

INSERT INTO reservations (ReservationID, ReservationDate, ReservationTime, PartySize, CustomerID, TableID) VALUES
(1, '2026-12-01', '18:00', 2, 1, 1),
(2, '2026-12-01', '19:00', 4, 2, 2),
(3, '2026-12-02', '17:30', 3, 3, 3),
(4, '2026-12-02', '20:00', 6, 4, 4),
(5, '2026-12-03', '18:30', 2, 5, 5),
(6, '2026-12-03', '19:30', 4, 6, 6);
