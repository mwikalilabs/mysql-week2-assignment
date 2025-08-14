--Write an SQL query to retrieve the checkNumber, paymentDate, and amount from the payments table.

--Write an SQL query to retrieve the orderDate, requiredDate, and status of orders that are currently 'In Process' from the orders table. Sort the results in descending order of orderDate

--Write a query to display the firstName, lastName, and email of employees whose job title is 'Sales Rep' and order them in descending order of employeeNumber.

--Write a query to retrieve all the columns and records from the offices table.

--Write a query to fetch the productName and quantityInStock from the products table. Sort the results in ascending order of buyPrice and limit the output to 5 records.

-- create database
CREATE DATABASE payment

 -- contact table
USE payment;
CREATE TABLE payment(
	id INT AUTO_INCREMENT PRIMARY KEY,
	checkNumber VARCHAR(255) NOT NULL,
    paymentDate DATE NOT NULL,
	amount DECIMAL(10,2) NOT NULL
 );

-- Retrieve the check number, payment date, and amount from the payments table.
SELECT checkNumber, paymentDate, amount
FROM payment;

--order table
USE payment;
CREATE TABLE orders (
id INT AUTO_INCREMENT PRIMARY KEY,
orderdate DATE NOT NULL,
requiredDate DATE NOT NULL,
status DATE NOT NULL
);

--retrieve the orderDate, requiredDate, and status of orders that are currently 'In Process' from the orders table. 
-- The results are sorted in descending order of the order date.
SELECT checkNumber, paymentDate, amount
FROM payment
SELECT orderdate, requiredDate, Status
FROM orders
#WHERE status = 'In Process'
--Sort the results in descending order of orderDate
ORDER BY orderDate DESC;

-- create table employees
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100)
);

-- alter table to add the column for job title
ALTER TABLE Employees
ADD job_title VARCHAR(100);

INSERT INTO Employees (FirstName,LastName, Email, job_title)
VALUES ('Mary', 'Tom ', 'Skagen@gmail', 'Software Engineer');

INSERT INTO Employees (FirstName,LastName, Email, job_title)
VALUES ('Linda', 'Ken ', 'Linda@gmail', 'Graphic Designer');

INSERT INTO Employees (FirstName,LastName, Email, job_title)
VALUES ('jamen', 'Vee ', 'vee@gmail', 'Sales Rep');

INSERT INTO Employees (FirstName,LastName, Email, job_title)
VALUES ('Brian', 'Kim ', 'kim@gmail', 'Data Analyst');

INSERT INTO Employees (FirstName,LastName, Email, job_title)
VALUES ('Peter', 'Kev ', 'kevr@gmail', 'Project Manager');

INSERT INTO Employees (FirstName,LastName, Email, job_title)
VALUES ('kate', 'Lyn ', 'lyn@gmail', 'Project Manager');

INSERT INTO Employees (FirstName,LastName, Email, job_title)
VALUES ('Liam', 'Kev ', 'Liam@gmail', 'Project Manager');

INSERT INTO Employees (FirstName,LastName, Email, job_title)
VALUES ('Peter', 'john ', 'Peter@gmail', 'Sales Rep');

INSERT INTO Employees (FirstName,LastName, Email, job_title)
VALUES ('Michael', 'Jackson ', 'Michael@gmail', 'Sales Rep');

-- add column for employee number
ALTER TABLE Employees
employee_number VARCHAR(100);

DATE payment.employees
SET employee_number = '202'
WHERE EmployeeID = 2


UPDATE payment.employees
SET employee_number = '303'
WHERE EmployeeID = 3


UPDATE payment.employees
SET employee_number = '404'
WHERE EmployeeID = 4 


UPDATE payment.employees
SET employee_number = '505'
WHERE EmployeeID = 5


UPDATE payment.employees
SET employee_number = '606'
WHERE EmployeeID = 6

UPDATE payment.employees
SET employee_number = '707'
WHERE EmployeeID = 7


UPDATE payment.employees
SET employee_number = '808'
WHERE EmployeeID = 8

UPDATE payment.employees
SET employee_number = '909'
WHERE EmployeeID = 9


--query to display the firstName, lastName, and email of employees whose job title is 'Sales Rep'
SELECT firstname, lastname, email
FROM employees
WHERE job_title = 'Sales Rep'; */
SELECT * FROM employees
--order them in descending order of employeeNumber.
ORDER BY employee_number DESC;


CREATE TABLE offices (
  officeCode varchar(10),
  city varchar(50) NOT NULL,
  phone varchar(50) NOT NULL,
  addressLine1 varchar(50) NOT NULL,
  addressLine2 varchar(50) DEFAULT NULL,
  state varchar(50) DEFAULT NULL,
  country varchar(50) NOT NULL,
  postalCode varchar(15) NOT NULL,
  territory varchar(10) NOT NULL,
  PRIMARY KEY (officeCode)
);

--query to retrieve all the columns and records from the offices table.
SELECT * FROM offices;

CREATE TABLE products (
  productCode varchar(15),
  productName varchar(70) NOT NULL,
  productLine varchar(50) NOT NULL,
  productScale varchar(10) NOT NULL,
  productVendor varchar(50) NOT NULL,
  productDescription text NOT NULL,
  quantityInStock smallint(6) NOT NULL,
  buyPrice decimal(10,2) NOT NULL,
  MSRP decimal(10,2) NOT NULL,
  PRIMARY KEY (productCode),
  FOREIGN KEY (productLine) REFERENCES productlines (productLine)
);


--query to fetch the productName and quantityInStock from the products table.
SELECT productName, quantityInStock
FROM products;


--Sort the results in ascending order of buyPrice and limit the output to 5 records.
SELECT * FROM Products
ORDER BY buyPrice ASC
LIMIT 5;
