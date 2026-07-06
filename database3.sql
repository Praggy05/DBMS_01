CREATE DATABASE PRAGGY;
USE PRAGGY;

CREATE ROLE 'admin_role';
CREATE ROLE 'manager_role';
CREATE ROLE 'employee_role';

GRANT ALL PRIVILEGES ON PRAGGY.* TO 'admin_role';

GRANT SELECT, INSERT, UPDATE
ON PRAGGY.* TO 'manager_role';

GRANT SELECT
ON PRAGGY.* TO 'employee_role';

CREATE USER 'admin1'@'localhost' IDENTIFIED BY 'Admin';
CREATE USER 'manager1'@'localhost' IDENTIFIED BY 'Manager';
CREATE USER 'employee1'@'localhost' IDENTIFIED BY 'Employee';

GRANT 'admin_role' TO 'admin1'@'localhost';
GRANT 'manager_role' TO 'manager1'@'localhost';
GRANT 'employee_role' TO 'employee1'@'localhost';

SET DEFAULT ROLE 'admin_role' TO 'admin1'@'localhost';
SET DEFAULT ROLE 'manager_role' TO 'manager1'@'localhost';
SET DEFAULT ROLE 'employee_role' TO 'employee1'@'localhost';

USE PRAGGY;
SHOW GRANTS

USE PRAGGY;
SELECT USER();
