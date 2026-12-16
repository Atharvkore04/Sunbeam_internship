CREATE DATABASE company;
SHOW DATABASES;
use company;

CREATE TABLE company(
    company_id INT PRIMARY KEY,
    company_name VARCHAR(50),
    location VARCHAR(50)
);


INSERT INTO Company VALUES
(1, 'TCS', 'Pune'),
(2, 'Infosys', 'Bangalore'),
(3, 'Wipro', 'Mumbai'),
(4, 'Google', 'Hyderabad'),
(5, 'Microsoft', 'Bangalore'),
(6, 'Amazon', 'Pune'),
(7, 'Accenture', 'Mumbai'),
(8, 'IBM', 'Delhi'),
(9, 'Capgemini', 'Pune'),
(10, 'Tech Mahindra', 'Hyderabad');

SELECT * from company;

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary INT,
    company_id INT,
    FOREIGN KEY (company_id) REFERENCES Company(company_id)
);

INSERT INTO Employee VALUES
(101, 'Rahul', 30000, 1),
(102, 'Amit', 35000, 2),
(103, 'Sneha', 40000, 3),
(104, 'Priya', 45000, 4),
(105, 'Akash', 50000, 5),
(106, 'Neha', 32000, 6),
(107, 'Rohan', 38000, 7),
(108, 'Pooja', 42000, 8),
(109, 'Kiran', 36000, 9),
(110, 'Vijay', 48000, 1);

SELECT * from Employee;

SELECT Employee.emp_id, Employee.emp_name,
       Company.company_name
FROM Employee
INNER JOIN Company
ON Employee.company_id = Company.company_id;

UPDATE Employee
SET salary = 50000
WHERE emp_id = 101;
select  *from  Employee;

DELETE FROM Employee
WHERE emp_id = 102;
select  *from  Employee;

SELECT * FROM Employee
WHERE salary > 30000;

SELECT MIN(salary) FROM Employee;

SELECT MAX(salary) FROM Employee;
