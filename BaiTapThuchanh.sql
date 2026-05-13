CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE Department(
	dept_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);
CREATE TABLE Employee(
	emp_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    emp_name VARCHAR(100) NOT NULL,
    gender INT DEFAULT 1,
    birth_date DATE ,
	salary DECIMAL(12,2)  ,
	dept_id INT,
	FOREIGN KEY (dept_id) REFERENCES Department(dept_id) 
);

CREATE TABLE Project(
	project_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL ,
    project_name VARCHAR(150) NOT NULL,
    emp_id INT,
    foreign key (emp_id) references Employee(emp_id) ,
    start_date DATE  DEFAULT (CURRENT_DATE) ,
	end_date DATE 
);

alter table Employee
add column email VARCHAR(100) UNIQUE;

alter table Project
modify column project_name VARCHAR(200);

alter table Project
add constraint end_date check (end_date >= start_date);

INSERT INTO Department(dept_id, dept_name, location) values
(1, 'IT', 'HaNoi'),
(2, 'HR', 'HCM' ),
(3, 'Marketing', 'Da Nang');

INSERT INTO Employee(emp_id, emp_name, gender, birth_date, salary, dept_id, email) values
(1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com' ),
(2, 'Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com' ),
(3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com' ),
(4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

INSERT INTO Project(project_id, project_name, emp_id, start_date, end_date) values

(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01' ),
(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01') ,
(103, 'Marketing Campaign', 4, '2024-03-01', NULL );

UPDATE Employee
SET salary = salary + 200
WHERE dept_id = 1;

UPDATE Project
SET end_date = '2024-12-31'
WHERE end_date IS NULL;

DELETE FROM Project WHERE start_date > '2024-02-01';

SELECT emp_name, email,
CASE 
WHEN gender = 1 THEN 'Nam'
WHEN gender = 0 THEN 'Nu'
END AS gender
FROM Employee;

SELECT emp_name
FROM Employee;

SELECT emp.emp_name, emp.salary, emp.dept_name
FROM Employee emp
INNER JOIN Department dept ON emp.dept_name = dept.dept_name
GROUP BY emp.emp_id;
