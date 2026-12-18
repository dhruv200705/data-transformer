# Data Transformer - SQL Project

## About the project

Data Transformer is a small MySQL project based on a company data system. It uses three tables: Customers, Orders and Employees.

I made this project to practise SQL queries used in basic data analysis. It covers joins, subqueries, date functions, string functions, CASE statements and window functions.

## Tables

### Customers
- CustomerID (Primary Key)
- FirstName
- LastName
- Email
- RegistrationDate

### Orders
- OrderID (Primary Key)
- CustomerID (Foreign Key)
- OrderDate
- TotalAmount

### Employees
- EmployeeID (Primary Key)
- FirstName
- LastName
- Department
- HireDate
- Salary

## What is included?

The SQL file contains all table creation statements, sample records and 17 practice queries:

1. INNER JOIN
2. LEFT JOIN
3. RIGHT JOIN
4. FULL OUTER JOIN result using `UNION`
5. Subquery to find customers with an order above the average order amount
6. Subquery to find employees earning above the average salary
7. Extract year and month from order dates
8. Calculate days between an order date and today
9. Format an order date
10. Combine first and last names
11. Replace a first name in the query result
12. Convert names to upper and lower case
13. Trim email values
14. Calculate a running order total
15. Rank orders by amount
16. Calculate a discount using `CASE`
17. Group employees by salary using `CASE`

## Software required

- MySQL Server 8.0 or newer
- MySQL Workbench (recommended)

## How to run the project

1. Open MySQL Workbench.
2. Connect to your MySQL Server.
3. Open the `data_transformer.sql` file.
4. Click the lightning icon to run the complete script.
5. The script creates the `data_transformer` database and inserts the sample data.
6. Run the queries one by one or run the full script again when you want to reset the sample tables.

## Assumptions

- MySQL 8.0 or newer is used because the project uses window functions such as `RANK()` and `SUM() OVER()`.
- MySQL does not directly support `FULL OUTER JOIN`. The project uses `LEFT JOIN`, `RIGHT JOIN` and `UNION` to get the same combined result.
- The discount is 10% when an order is above 1000, 5% when it is above 500, and 0% otherwise.
- Salary groups are: High = 60000 or more, Medium = 45000 to below 60000, and Low = below 45000.
- The date difference query uses the current date when it is executed, so its result changes over time.
- Extra sample records are included so that the queries show more useful results. The two customer rows, two order rows and two employee rows from the task are also included.

## Project files

- `data_transformer.sql` - creates the database and tables, adds sample data, and contains the 17 SQL queries.
- `README.md` - project details and instructions.

## Author

Student SQL Practice Project
