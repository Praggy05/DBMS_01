CREATE DATABASE Pragun;
USE Pragun;
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Gender CHAR(1),
    DateOfBirth DATE,
    Email VARCHAR(100) UNIQUE,
    PhoneNumber VARCHAR(15),
    HireDate DATE NOT NULL,
    JobTitle VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);
INSERT INTO Employee (
    EmployeeID,
    FirstName,
    LastName,
    Gender,
    DateOfBirth,
    Email,
    PhoneNumber,
    HireDate,
    JobTitle,
    Department,
    Salary
)
VALUES (
    101,
    'John',
    'Smith',
    'M',
    '1995-06-15',
    'john.smith@example.com',
    '9876543210',
    '2024-01-10',
    'Software Engineer',
    'IT',
    75000.00
);
CREATE USER 'pragun'@'localhost'
IDENTIFIED BY 'pr@gunthebo55';

GRANT SELECT
ON Pragun.Employee
TO 'pragun'@'localhost';

CREATE USER 'pragunwriteonly'@'localhost'
IDENTIFIED BY 'pragunwriteonly';

GRANT INSERT
ON Pragun.Employee
TO 'pragunwriteonly'@'localhost';

REVOKE SELECT, INSERT
ON Pragun.Employee
TO 'pragunwriteonly'@'localhost';


