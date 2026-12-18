-- Data Transformer
-- A small MySQL project for practising joins, subqueries, date functions,
-- string functions, and window functions.
-- Run this file in MySQL 8.0 or newer.

CREATE DATABASE IF NOT EXISTS data_transformer;
USE data_transformer;

-- Start fresh each time this script is run.
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Customers;

-- 1. Customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100),
    RegistrationDate DATE
);

-- 2. Orders
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_orders_customers
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 3. Employees
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10, 2) NOT NULL
);

-- Sample customer records from the task, plus a few extra rows for practice.
INSERT INTO Customers
    (CustomerID, FirstName, LastName, Email, RegistrationDate)
VALUES
    (1, 'John',  'Doe',    'john.doe@email.com',  '2022-03-15'),
    (2, 'Jane',  'Smith',  'jane.smith@email.com','2021-11-02'),
    (3, 'Robert','Brown',  'robert.brown@email.com','2023-01-10'),
    (4, 'Emily', 'Davis',  'emily.davis@email.com','2023-05-22'),
    (5, 'Amit',  'Patel',  'amit.patel@email.com','2024-02-14');

-- The first two orders match the sample data in the task.
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
    (101, 1, '2023-07-01', 150.50),
    (102, 2, '2023-07-03', 200.75),
    (103, 1, '2023-08-12', 650.00),
    (104, 3, '2023-09-05', 1250.00),
    (105, 2, '2023-10-18', 520.00),
    (106, 4, '2024-01-09', 85.25),
    (107, 3, '2024-02-20', 980.00);

-- The first two employee records match the sample data in the task.
INSERT INTO Employees
    (EmployeeID, FirstName, LastName, Department, HireDate, Salary)
VALUES
    (1, 'Mark',  'Johnson', 'Sales',      '2020-01-15', 50000.00),
    (2, 'Susan', 'Lee',     'HR',         '2021-03-20', 55000.00),
    (3, 'David', 'Wilson',  'IT',         '2019-06-10', 70000.00),
    (4, 'Priya', 'Shah',    'Marketing',  '2022-08-01', 42000.00),
    (5, 'Ravi',  'Mehta',   'Sales',      '2023-04-17', 46000.00);


-- QUERIES TO PERFORM

-- 1. INNER JOIN: orders with the customer who placed each order.
SELECT o.OrderID, c.CustomerID, c.FirstName, c.LastName,
       o.OrderDate, o.TotalAmount
FROM Orders AS o
INNER JOIN Customers AS c ON o.CustomerID = c.CustomerID
ORDER BY o.OrderID;


-- 2. LEFT JOIN: show every customer, including customers without orders.
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers AS c
LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
ORDER BY c.CustomerID, o.OrderID;


-- 3. RIGHT JOIN: show every order and its customer details.
SELECT o.OrderID, o.OrderDate, o.TotalAmount,
       c.CustomerID, c.FirstName, c.LastName
FROM Customers AS c
RIGHT JOIN Orders AS o ON c.CustomerID = o.CustomerID
ORDER BY o.OrderID;


-- 4. FULL OUTER JOIN:
-- MySQL does not have FULL OUTER JOIN, so combine LEFT and RIGHT JOIN
-- results with UNION. UNION removes the duplicate matching rows.
SELECT c.CustomerID, c.FirstName, c.LastName,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers AS c
LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, c.LastName,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers AS c
RIGHT JOIN Orders AS o ON c.CustomerID = o.CustomerID;


-- 5. Customers who have at least one order above the average order amount.
SELECT DISTINCT c.CustomerID, c.FirstName, c.LastName
FROM Customers AS c
INNER JOIN Orders AS o ON c.CustomerID = o.CustomerID
WHERE o.TotalAmount > (SELECT AVG(TotalAmount) FROM Orders);


-- 6. Employees whose salary is above the average employee salary.
SELECT EmployeeID, FirstName, LastName, Department, Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees)
ORDER BY Salary DESC;


-- 7. Get the year and month from each order date.
SELECT OrderID,
       YEAR(OrderDate) AS OrderYear,
       MONTH(OrderDate) AS OrderMonth
FROM Orders
ORDER BY OrderID;


-- 8. Find how many days have passed between the order date and today.
SELECT OrderID, OrderDate,
       DATEDIFF(CURDATE(), OrderDate) AS DaysSinceOrder
FROM Orders
ORDER BY OrderID;


-- 9. Display order dates in DD-MMM-YYYY format.
SELECT OrderID,
       DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedOrderDate
FROM Orders
ORDER BY OrderID;


-- 10. Join first name and last name to make a full name.
SELECT CustomerID,
       CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers
ORDER BY CustomerID;


-- 11. Replace "John" with "Jonathan" in the customer first-name output.
-- This changes the query result only; it does not update the table.
SELECT CustomerID,
       REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedFirstName
FROM Customers
ORDER BY CustomerID;


-- 12. Convert first names to uppercase and last names to lowercase.
SELECT CustomerID,
       UPPER(FirstName) AS FirstNameUpper,
       LOWER(LastName) AS LastNameLower
FROM Customers
ORDER BY CustomerID;


-- 13. Remove spaces from the start and end of each email value.
SELECT CustomerID, TRIM(Email) AS CleanEmail
FROM Customers
ORDER BY CustomerID;


-- 14. Calculate the running total of order amounts by order date.
SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (
           ORDER BY OrderDate, OrderID
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS RunningTotal
FROM Orders
ORDER BY OrderDate, OrderID;


-- 15. Rank orders from highest to lowest amount.
SELECT OrderID, TotalAmount,
       RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders
ORDER BY OrderRank;


-- 16. Give a discount based on the order amount.
-- Assumption: over 1000 = 10%, over 500 = 5%, otherwise no discount.
SELECT OrderID, TotalAmount,
       CASE
           WHEN TotalAmount > 1000 THEN TotalAmount * 0.10
           WHEN TotalAmount > 500 THEN TotalAmount * 0.05
           ELSE 0
       END AS DiscountAmount
FROM Orders
ORDER BY OrderID;


-- 17. Put employees into salary groups.
-- Assumption: 60000 or more = High, 45000 to 59999.99 = Medium,
-- below 45000 = Low.
SELECT EmployeeID, FirstName, LastName, Salary,
       CASE
           WHEN Salary >= 60000 THEN 'High'
           WHEN Salary >= 45000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees
ORDER BY Salary DESC;
