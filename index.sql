create DATABASE company_db;
create TABLE employees (
     emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50),
    department  VARCHAR(100),
    salary INT ,
    manager_id INT PRIMARY KEY ,
    city VARCHAR(100)

);
INSERT INTO employees (emp_name,department,salary,manager_id,city) VALUES 
( "Noor", "HR", 50000, 3, "Beirut"),
(" Hassan", "IT", 60000, 4, "Baalback"),
( "Hady", "HR", 70000, NULL, "Beirut"),
(" Ali", "IT", 80000, NULL," Tripoli"),
( "Mouhammad"," Sales", 45000, 6, "Saida"),
(" Zayn", "Sales", 65000, NULL, "Beqaa");

--all distinct departments -->
SELECT  DISTINCT department FROM employees ;

SELECT emp_name ,salary FROM employees WHERE salary > 50000  AND (department="IT" OR department="HR ");

--names start with the letter 'H'-->
SELECT emp_name FROM employees 
WHERE emp_name LIKE "H%";

SELECT salary
FROM employees
ORDER BY salary ASC
LIMIT 3;
-- total salary>
SELECT department, SUM(salary) AS 'paid_salary'
FROM employees
GROUP BY department;

SELECT department, SUM(salary) AS 'paid_salary'
FROM employees
GROUP BY department WITH ROLLUP;

SELECT * FROM employees 
WHERE city = "Beirut"
UNION
SELECT * FROM employees
WHERE city = "Beqaa"

---salary is greater than the average salary ->

SELECT emp_name FROM employees WHERE salary> (SELECT AVG(salary) FROM employees)

SELECT E1.emp_id, E1.emp_name, E1.manager_id, E2.emp_id, E2.emp_name
FROM employees as E1 INNER JOIN employees as E2
ON E1.manager_id = E2.emp_id;


CREATE VIEW IT_EMPLOYEES AS
SELECT emp_name, department, salary
FROM employees
WHERE department = 'IT';

SELECT * FROM IT_EMPLOYEES;

DELIMITER $$

CREATE PROCEDURE GetAllEmployees()
BEGIN
    SELECT * FROM employees;
END $$


DELIMITER ;

CALL GetAllEmployees();


DELIMITER $$

CREATE PROCEDURE GetEmployeesByDepartment(IN d_name VARCHAR(50))
BEGIN
    SELECT * FROM employees WHERE department = d_name;
END $$


DELIMITER ;

CALL GetEmployeesByDepartment('IT');

DELIMITER $$

CREATE PROCEDURE GetEmployeesBySalary(IN s_range DECIMAL(7,2))
BEGIN
    SELECT * FROM employees WHERE salary > s_range;
END $$


DELIMITER ;

CALL GetEmployeesBySalary(30000);