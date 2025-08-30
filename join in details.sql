create database company;
use company;
create table department(depart_ID  int primary key , dept_code varchar(50) not null, dept_name varchar(40), location ENUM('mumbai', 'pune', 'delhi', 'Bihar'));create table department(depart_ID  int primary key , dept_code varchar(50) not null, dept_name varchar(40), location ENUM('mumbai', 'pune', 'delhi', 'Bihar'));
desc department;
INSERT INTO department (depart_ID, dept_code, dept_name, location) VALUES
(1, 'HR001', 'Manav Sansadhan', 'delhi'),
(2, 'IT002', 'Soochna Praudyogiki', 'mumbai'),
(3, 'FIN003', 'Vitt Vibhag', 'pune'),
(4, 'MKT004', 'Vipanan Vibhag', 'Bihar'),
(5, 'OPS005', 'Sanchalan', 'mumbai');
select * from department;
CREATE TABLE employees (
    emp_ID INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    emp_code VARCHAR(40),
    Gender ENUM('male', 'female', 'trans'),
    dob DATE NOT NULL,
    joing_date DATETIME NOT NULL,
    salary BIGINT NOT NULL,
    working_time TIME NOT NULL
);
ALTER TABLE employees 
ADD COLUMN rate FLOAT NOT NULL, 
ADD COLUMN is_active BOOLEAN NOT NULL;
ALTER TABLE employees 
ADD COLUMN profile_pic blob NOT NULL;
ALTER TABLE employees 
ADD COLUMN depart_ID INT,
ADD CONSTRAINT depart_ID FOREIGN KEY (depart_ID) REFERENCES department(depart_ID);



create table department(depart_ID  int primary key , dept_code varchar(50) not null, dept_name varchar(40), location ENUM('mumbai', 'pune', 'delhi', 'Bihar'));
INSERT INTO department (depart_ID, dept_code, dept_name, location) VALUES
(1, 'HR001', 'Manav Sansadhan', 'delhi'),
(2, 'IT002', 'Soochna Praudyogiki', 'mumbai'),
(3, 'FIN003', 'Vitt Vibhag', 'pune'),
(4, 'MKT004', 'Vipanan Vibhag', 'Bihar'),
(5, 'OPS005', 'Sanchalan', 'mumbai');
INSERT INTO employees (
    emp_ID, emp_name, emp_code, Gender, dob, joing_date, salary, working_time, rate, is_active, profile_pic, depart_ID
) VALUES
(1, 'John Doe', 'E1001', 'male', '1990-05-15', '2020-01-01 09:00:00', 75000, '09:00:00', 1.5, TRUE, 'assa', 1),
(2, 'Alice Smith', 'E1002', 'female', '1988-07-10', '2018-03-15 08:30:00', 82000, '08:30:00', 1.7, TRUE, 'dfsd', 2),
(3, 'Bob Johnson', 'E1003', 'male', '1992-09-20', '2019-06-20 09:00:00', 67000, '09:00:00', 1.3, TRUE, 'fse', 1),
(4, 'Carol White', 'E1004', 'female', '1985-01-05', '2015-11-01 10:00:00', 90000, '10:00:00', 2.0, TRUE, 'seft', 3),
(5, 'David Lee', 'E1005', 'male', '1995-12-25', '2021-05-10 08:45:00', 62000, '08:45:00', 1.1, TRUE, 'wq3e', 2),
(6, 'Emily Tran', 'E1006', 'female', '1993-03-30', '2017-07-12 09:15:00', 71000, '09:15:00', 1.4, TRUE, 'awer', 1),
(7, 'Zach King', 'E1007', 'male', '1987-11-22', '2016-09-01 10:30:00', 85000, '10:30:00', 1.8, TRUE, 'q2343q', 2),
(8, 'Nina Patel', 'E1008', 'female', '1991-08-12', '2019-02-18 09:45:00', 73000, '09:45:00', 1.6, TRUE, 'qw3q', 3),
(9, 'Oscar Gomez', 'E1009', 'male', '1989-04-14', '2022-01-05 08:15:00', 66000, '08:15:00', 1.2, TRUE, 'wqr', 1),
(10, 'Tracy Morgan', 'E1010', 'trans', '1994-10-08', '2020-04-20 07:55:00', 70000, '07:55:00', 1.4, TRUE, 'qw35', 2);

select * from department;


select * from employees;

-- Qestion 1 
select *
from employees e
join department d
using(depart_ID);

-- question2
SELECT 
    e.emp_ID, e.emp_name, e.emp_code,e.Gender,e.dob,e.joing_date,e.salary,e.working_time,e.rate,
    e.is_active,
    e.profile_pic,
    d.dept_name
FROM 
    employees e
LEFT JOIN 
    department d ON e.depart_ID = d.depart_ID;


-- Question3
SELECT 
    d.depart_ID,
    d.dept_code,
    d.dept_name,
    d.location,
    e.emp_ID,
    e.emp_name,
    e.emp_code,
    e.Gender,
    e.dob,
    e.joing_date,
    e.salary,
    e.working_time,
    e.rate,
    e.is_active,
    e.profile_pic
FROM 
    department d
LEFT JOIN 
    employees e ON d.depart_ID = e.depart_ID;



-- Question 4

SELECT 
    e.emp_ID,
    e.emp_name,
    e.emp_code,
    e.Gender,
    e.dob,
    e.joing_date,
    e.salary,
    e.working_time,
    e.rate,
    e.is_active,
    e.profile_pic
FROM 
    employees e
LEFT JOIN 
    department d ON e.depart_ID = d.depart_ID
WHERE 
    e.depart_ID IS NULL;

-- question5

SELECT 
    d.depart_ID,
    d.dept_code,
    d.dept_name,
    d.location
FROM 
    department d
LEFT JOIN 
    employees e ON d.depart_ID = e.depart_ID
WHERE 
    e.emp_ID IS NULL;



