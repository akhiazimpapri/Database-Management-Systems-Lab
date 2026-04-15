-- Create and use database
CREATE DATABASE IF NOT EXISTS Employee;
USE Employee;

-- =========================
-- 1. Create Tables
-- =========================

CREATE TABLE employee (
    employee_name VARCHAR(50),
    street VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE company (
    company_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE works (
    employee_name VARCHAR(50),
    company_name VARCHAR(50),
    salary INT
);

CREATE TABLE manages (
    employee_name VARCHAR(50),
    manager_name VARCHAR(50)
);

-- Employee
INSERT INTO employee VALUES 
('Arif','51 upashahar','Rajshahi'),
('Sumon','52 east','Moynamati'),
('Sagar','Neemgachhi','Sirajgong'),
('Abdul','Binodpur','Rajshahi'),
('Himesh','Nazrul avenue','Dhaka'),
('Amirul','Chawk bazar','Sylhet'),
('Sajib','99 north','Chittagong');

-- Company
INSERT INTO company VALUES 
('Agrani','Rajshahi'),
('Sonali','Sylhet'),
('Janata','Dhaka');

-- Works
INSERT INTO works VALUES 
('Sumon','Agrani',12000),
('Abdul','Sonali',13000),
('Himesh','Agrani',6000),
('Amirul','Sonali',20000),
('Sagar','Sonali',8000),
('Arif','Janata',13000),
('Sajib','Janata',9000);

-- Manages
INSERT INTO manages VALUES 
('Amirul','Amirul'),
('Abdul','Amirul'),
('Sagar','Amirul'),
('Sumon','Sumon'),
('Himesh','Sumon'),
('Arif','Arif'),
('Sajib','Arif');

-- 2. Employees working for Sonali
SELECT employee_name
FROM works
WHERE company_name = 'Sonali';

-- 3. Name, street, city of employees working for Agrani
SELECT e.employee_name, e.street, e.city
FROM employee e
JOIN works w ON e.employee_name = w.employee_name
WHERE w.company_name = 'Agrani';

-- 4. Employees working for Sonali and salary > 12000
SELECT e.employee_name, e.street, e.city
FROM employee e
JOIN works w ON e.employee_name = w.employee_name
WHERE w.company_name = 'Sonali'
AND w.salary > 12000;

-- 5. Employees living in same city as their company
SELECT e.employee_name
FROM employee e
JOIN works w ON e.employee_name = w.employee_name
JOIN company c ON w.company_name = c.company_name
WHERE e.city = c.city;

-- 6. Employees same city & street as manager
SELECT e.employee_name
FROM employee e
JOIN manages mg ON e.employee_name = mg.employee_name
JOIN employee m ON mg.manager_name = m.employee_name
WHERE e.city = m.city
AND e.street = m.street;

-- 7. Employees NOT working for Sonali
SELECT employee_name
FROM works
WHERE employee_name NOT IN (
    SELECT employee_name
    FROM works
    WHERE company_name = 'Sonali'
);

-- 8. Employees earning more than ALL Janata employees
SELECT employee_name
FROM works
WHERE salary > ALL (
    SELECT salary
    FROM works
    WHERE company_name = 'Janata'
);

-- 9. Employees earning more than average of their company
SELECT w1.employee_name
FROM works w1
WHERE w1.salary > (
    SELECT AVG(w2.salary)
    FROM works w2
    WHERE w1.company_name = w2.company_name
);

-- 10. Company with most employees
SELECT company_name
FROM works
GROUP BY company_name
ORDER BY COUNT(*) DESC
LIMIT 1;

-- 11. Company with smallest payroll
SELECT company_name
FROM works
GROUP BY company_name
ORDER BY SUM(salary) ASC
LIMIT 1;

-- 12. Companies with avg salary > Agrani
SELECT company_name
FROM works
GROUP BY company_name
HAVING AVG(salary) > (
    SELECT AVG(salary)
    FROM works
    WHERE company_name = 'Agrani'
);

-- 13. Change Arif city to Natore
UPDATE employee
SET city = 'Natore'
WHERE employee_name = 'Arif';

-- 14. 10% raise for Agrani employees
UPDATE works
SET salary = salary * 1.10
WHERE company_name = 'Agrani';

-- 15. 10% raise for all managers
UPDATE works
SET salary = salary * 1.10
WHERE employee_name IN (
    SELECT manager_name FROM manages
);

-- 16. Managers raise rule (10% or 3%)
UPDATE works
SET salary = CASE
    WHEN salary * 1.10 > 19000 THEN salary * 1.03
    ELSE salary * 1.10
END
WHERE employee_name IN (
    SELECT manager_name FROM manages
);

-- 17. Delete Janata employees
DELETE FROM works
WHERE company_name = 'Janata';

-- 18. Create view
CREATE VIEW manager_avg AS
SELECT mg.manager_name, AVG(w.salary) AS avg_salary
FROM manages mg
JOIN works w ON mg.employee_name = w.employee_name
GROUP BY mg.manager_name;