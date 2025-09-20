-- ======================================
-- Assignment: Database Design and Normalization
-- File: answers.sql
-- ======================================

-- ==========================
-- Question 1: Achieving 1NF
-- ==========================
-- Original table: ProductDetail
-- Columns: OrderID, CustomerName, Products
-- Problem: Products column contains multiple values (violates 1NF)
-- Goal: Each row represents a single product for an order

-- Step 1: Create the normalized table
CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(50)
);

-- Step 2: Insert transformed data (one row per product)
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product) VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse'),
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse'),
(103, 'Emily Clark', 'Phone');

-- Optional: view the new table
SELECT * FROM ProductDetail_1NF;


-- ==========================
-- Question 2: Achieving 2NF
-- ==========================
-- Original table: OrderDetails (already in 1NF)
-- Columns: OrderID, CustomerName, Product, Quantity
-- Problem: CustomerName depends only on OrderID (partial dependency)
-- Goal: Remove partial dependency to achieve 2NF

-- Step 1: Create a table for Orders (OrderID -> CustomerName)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Step 2: Insert order-level data
INSERT INTO Orders (OrderID, CustomerName) VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Step 3: Create a table for OrderItems (OrderID + Product -> Quantity)
CREATE TABLE OrderItems (
    OrderID INT,
    Product VARCHAR(50),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Step 4: Insert normalized order items
INSERT INTO OrderItems (OrderID, Product, Quantity) VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);

-- Optional: view the normalized tables
SELECT * FROM Orders;
SELECT * FROM OrderItems;
