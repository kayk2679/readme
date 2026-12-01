-- Byte and Bite: database creation script
-- Run this first in DB Browser for SQLite.
-- Foreign-key enforcement is enabled for this connection.

PRAGMA foreign_keys = ON;

-- Drop existing objects in dependency order so this script can be rerun.
DROP VIEW IF EXISTS CustomerOrderSummary;
DROP VIEW IF EXISTS ReservationDetails;

DROP TABLE IF EXISTS orderdetail;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS reservations;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS menuitem;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS "tables";

CREATE TABLE customer (
    CustomerID INTEGER PRIMARY KEY,
    CustomerName TEXT,
    CustomerPhone TEXT,
    CustomerEmail TEXT
);

CREATE TABLE employee (
    EmployeeID INTEGER PRIMARY KEY,
    EmployeeName TEXT,
    EmployeePhone TEXT,
    EmployeeRole TEXT
);

CREATE TABLE menuitem (
    MenuItemID INTEGER PRIMARY KEY,
    ItemName TEXT,
    ItemDescription TEXT,
    ItemPrice REAL,
    ItemInvQty INTEGER
);

CREATE TABLE "tables" (
    TableID INTEGER PRIMARY KEY,
    TableNumber INTEGER,
    TableCapacity INTEGER,
    TableAvailibilityStatus INTEGER
);

CREATE TABLE orders (
    OrderId INTEGER PRIMARY KEY,
    CustomerID INTEGER,
    EmployeeID INTEGER,
    OrderDate TEXT,
    Status TEXT,
    FOREIGN KEY (CustomerID) REFERENCES customer(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES employee(EmployeeID)
);

CREATE TABLE orderdetail (
    OrderDetailID INTEGER PRIMARY KEY,
    OrderId INTEGER NOT NULL,
    MenuItemID INTEGER NOT NULL,
    Quantity INTEGER NOT NULL CHECK (Quantity > 0),
    UnitPrice REAL NOT NULL CHECK (UnitPrice >= 0),
    FOREIGN KEY (OrderId) REFERENCES orders(OrderId),
    FOREIGN KEY (MenuItemID) REFERENCES menuitem(MenuItemID)
);

CREATE TABLE payment (
    PaymentID INTEGER PRIMARY KEY,
    Amount REAL,
    PaymentDate TEXT,
    PaymentMethod TEXT,
    OrderID INTEGER,
    EmployeeID INTEGER,
    FOREIGN KEY (OrderID) REFERENCES orders(OrderId),
    FOREIGN KEY (EmployeeID) REFERENCES employee(EmployeeID)
);

CREATE TABLE reservations (
    ReservationID INTEGER PRIMARY KEY,
    ReservationDate TEXT,
    ReservationTime TEXT,
    PartySize INTEGER,
    CustomerID INTEGER,
    TableID INTEGER,
    FOREIGN KEY (CustomerID) REFERENCES customer(CustomerID),
    FOREIGN KEY (TableID) REFERENCES "tables"(TableID)
);
