CREATE DATABASE IF NOT EXISTS Employees;
USE Employees;

-- Create Tables
CREATE TABLE employee (
    employee_name VARCHAR(50),
    street VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE works (
    employee_name VARCHAR(50),
    company_name VARCHAR(50),
    salary INT
);

CREATE TABLE company (
    company_name VARCHAR(50),
    city VARCHAR(50)
);

-- Insert Data

-- Employee
INSERT INTO employee VALUES 
('Arif','51 upashahar','Rajshahi'),
('Sumon','52 east','Moynamati'),
('Sagar','Neemgachhi','Sirajgong'),
('Abdul','Binodpur','Rajshahi'),
('Himesh','Nazrul avenue','Dhaka'),
('Amirul','Chawk bazar','Sylhet'),
('Sajib','99 north','Chittagong');

-- Works
INSERT INTO works VALUES 
('Sumon','Agrani',12000),
('Abdul','Sonali',13000),
('Himesh','Agrani',6000),
('Amirul','Sonali',20000),
('Sagar','Sonali',8000),
('Arif','Janata',13000),
('Sajib','Janata',9000);

-- Company
INSERT INTO company VALUES 
('Agrani','Rajshahi'),
('Sonali','Sylhet'),
('Janata','Dhaka');

-- Queries

-- b
SELECT employee_name FROM employee WHERE city = 'Rajshahi';

-- c
SELECT employee_name, street FROM employee WHERE city = 'Rajshahi';

-- d(i)
SELECT employee_name FROM works WHERE company_name = 'Sonali';
-- d(ii)
SELECT employee_name FROM works WHERE company_name = 'Agrani';
-- d(iii)
SELECT employee_name FROM works WHERE company_name = 'Janata';

-- e(i)
SELECT employee_name, salary FROM works WHERE company_name = 'Sonali';
-- e(ii)
SELECT employee_name, salary FROM works WHERE company_name = 'Agrani';
-- e(iii)
SELECT employee_name, salary FROM works WHERE company_name = 'Janata';

-- f(i)
SELECT employee_name FROM works WHERE salary = 12000;
-- f(ii)
SELECT employee_name FROM works WHERE salary >= 12000;
-- f(iii)
SELECT employee_name FROM works WHERE salary < 12000;

-- g(i)
SELECT employee_name, company_name FROM works WHERE salary = 12000;
-- g(ii)
SELECT employee_name, company_name FROM works WHERE salary >= 12000;
-- g(iii)
SELECT employee_name, company_name FROM works WHERE salary < 12000;

-- h
SELECT e.employee_name, e.street, e.city
FROM employee e
JOIN works w ON e.employee_name = w.employee_name
WHERE w.company_name = 'Agrani';

-- i
SELECT e.employee_name, e.street, e.city
FROM employee e
JOIN works w ON e.employee_name = w.employee_name
WHERE w.salary >= 10000;

-- j
SELECT e.employee_name, w.company_name, w.salary
FROM employee e
JOIN works w ON e.employee_name = w.employee_name
WHERE e.city = 'Rajshahi';

-- k
SELECT e.employee_name, e.street, e.city, w.company_name
FROM employee e
JOIN works w ON e.employee_name = w.employee_name
WHERE w.salary >= 10000;

-- l
SELECT e.employee_name, e.street, e.city
FROM employee e
JOIN works w ON e.employee_name = w.employee_name
WHERE w.company_name = 'Sonali'
AND w.salary > 12000;

-- m
SELECT employee_name
FROM works
WHERE employee_name NOT IN (
    SELECT employee_name FROM works WHERE company_name = 'Sonali'
);

-- n
UPDATE employee
SET city = 'Natore'
WHERE employee_name = 'Arif';

-- o
UPDATE works
SET salary = salary * 1.10
WHERE company_name = 'Agrani';

-- p
DELETE FROM employee
WHERE employee_name = 'Sagar';

-- q
ALTER TABLE works
ADD manager VARCHAR(50);