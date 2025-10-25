CREATE DATABASE ORG;
SHOW DATABASES;
USE ORG;

CREATE TABLE Worker(
	WORKER_ID INT NOT NULL PRIMARY KEY auto_increment,
    FIRST_NAME CHAR(25),
    LAST_NAME CHAR(25),
    SALARY INT(15),
    JOINING_DATE datetime,
    DEPARTMENT CHAR(25)
    );


INSERT INTO Worker 
(FIRST_NAME, LAST_NAME, SALARY, JOINING_DATE, DEPARTMENT) 
VALUES
('Aarav', 'Sharma', 60000, '2020-01-15 09:30:00', 'IT'),
('Olivia', 'Brown', 72000, '2019-07-22 10:00:00', 'Finance'),
('Rohan', 'Mehta', 85000, '2018-11-12 09:00:00', 'Operations'),
('Emily', 'Davis', 61000, '2021-05-09 08:45:00', 'Marketing'),
('Neha', 'Verma', 54000, '2022-03-03 10:30:00', 'HR'),
('Liam', 'Johnson', 94000, '2017-01-17 09:15:00', 'IT'),
('Priya', 'Patel', 68000, '2020-09-20 09:20:00', 'Finance'),
('John', 'Thomas', 58000, '2021-08-11 08:55:00', 'HR'),
('Ananya', 'Reddy', 89000, '2019-12-01 09:40:00', 'Operations'),
('Aditi', 'Singh', 63000, '2022-07-25 10:10:00', 'Marketing'),
('Ethan', 'Taylor', 97000, '2018-04-16 09:05:00', 'IT'),
('Raj', 'Kumar', 75000, '2023-01-19 10:25:00', 'Finance'),
('Sophia', 'Williams', 56000, '2019-05-27 08:50:00', 'HR'),
('Manish', 'Gupta', 83000, '2020-11-05 09:10:00', 'Operations'),
('Isabella', 'Moore', 70000, '2018-09-23 09:35:00', 'Marketing');

INSERT INTO Worker 
(FIRST_NAME, SALARY, JOINING_DATE, DEPARTMENT) 
VALUES ('Gabbar',1000000,'2018-09-20 09:35:00','Ransom');
select* from Worker;

CREATE TABLE Bonus(
WORKER_REF_ID INT,
BOUNUS_AMOUNT INT,
BONUS_DATE datetime,
foreign key(WORKER_REF_ID) references Worker(WORKER_ID) ON delete cascade);

INSERT INTO Bonus (WORKER_REF_ID, BOUNUS_AMOUNT, BONUS_DATE) VALUES
(1, 5000, '2021-02-10 10:30:00'),
(2, 7000, '2020-08-15 09:45:00'),
(3, 8000, '2019-12-25 11:15:00'),
(4, 4000, '2022-06-01 08:50:00'),
(5, 3500, '2023-04-10 09:20:00'),
(6, 10000, '2018-03-20 10:10:00'),
(7, 6000, '2021-09-05 09:40:00'),
(8, 4500, '2022-01-12 08:55:00'),
(9, 8500, '2020-02-18 10:25:00'),
(10, 5000, '2023-07-10 09:15:00'),
(11, 11000, '2019-05-01 09:05:00'),
(12, 7000, '2024-02-15 10:35:00'),
(13, 4000, '2020-06-10 09:55:00'),
(14, 9000, '2021-12-22 10:00:00'),
(15, 5500, '2019-10-30 09:35:00'),
-- some workers get a second bonus
(3, 6000, '2021-12-05 10:45:00'),
(6, 12000, '2022-08-20 09:10:00'),
(9, 7500, '2023-03-11 08:40:00'),
(12, 6500, '2024-10-10 09:30:00'),
(15, 5000, '2020-03-15 09:00:00');

Select * from Bonus;

CREATE TABLE Title(
	WORKER_REF_ID INT,
    WORKER_TITLE CHAR(25),
    AFFECTED_FROM DATETIME,
    foreign key (WORKER_REF_ID) references WORKER(WORKER_ID)
    ON DELETE CASCADE
);

INSERT INTO Title (WORKER_REF_ID, WORKER_TITLE, AFFECTED_FROM) VALUES
(1, 'Software Engineer', '2020-01-15 09:30:00'),
(2, 'Financial Analyst', '2019-07-22 10:00:00'),
(3, 'Operations Manager', '2018-11-12 09:00:00'),
(4, 'Marketing Executive', '2021-05-09 08:45:00'),
(5, 'HR Associate', '2022-03-03 10:30:00'),
(6, 'Senior Developer', '2017-01-17 09:15:00'),
(7, 'Accountant', '2020-09-20 09:20:00'),
(8, 'HR Executive', '2021-08-11 08:55:00'),
(9, 'Operations Lead', '2019-12-01 09:40:00'),
(10, 'Marketing Associate', '2022-07-25 10:10:00'),
(11, 'Tech Lead', '2018-04-16 09:05:00'),
(12, 'Finance Executive', '2023-01-19 10:25:00'),
(13, 'HR Coordinator', '2019-05-27 08:50:00'),
(14, 'Operations Specialist', '2020-11-05 09:10:00'),
(15, 'Digital Marketer', '2018-09-23 09:35:00'),
-- promotions / title updates over time
(1, 'Senior Software Engineer', '2022-06-10 09:00:00'),
(3, 'Regional Operations Head', '2021-12-15 10:15:00'),
(6, 'Tech Lead', '2020-09-01 09:45:00'),
(9, 'Operations Director', '2023-05-25 10:30:00'),
(11, 'Engineering Manager', '2022-02-20 09:25:00');


SELECT SALARY FROM Worker;
SELECT FIRST_NAME,SALARY FROM Worker;


SELECT 44+11;

SELECT now();

SELECT LCASE("ABHAY MINHAS");
SELECT ucase("abhay minhas");

SELECT * FROM Worker;
SELECT * FROM Worker WHERE SALARY >90000;

SELECT * FROM Worker WHERE DEPARTMENT = 'HR';
SELECT * FROM Worker WHERE SALARY BETWEEN 70000 AND 90000;
-- REDUCE OR STATEMENT
-- HR,ADMIN
SELECT * FROM Worker WHERE DEPARTMENT = 'HR' or DEPARTMENT = 'Adimn' or DEPARTMENT = 'Account';
 
select * from Worker Where department in ('HR','Admin','Account');

-- not
select * from Worker Where department not in ('HR','Admin','Account');

-- is null
select * from Worker where LAST_NAME IS NULL;

-- wild cards
select * from Worker where FIRST_NAME LIKE '%i%'; -- firstname where i comes
select * from Worker where FIRST_NAME LIKE '_i%'; -- firstname where i comes second place

-- Sorting
select * from Worker order by salary;
select * from Worker order by salary desc;

-- Distinct values
 select distinct DEPARTMENT FROM Worker;

-- Data Grouping
select department from worker group by department;
-- give the same name after select and group by keyword its nomenclature 

select department, count(*) from Worker group by department;
select department, count(department) from Worker group by department;

-- avg salary per department;
select department, avg(salary) from worker group by department;

-- MIN 
select department, min(salary) from worker group by department;

-- MAX
select department, max(salary) from worker group by department;

-- SUM
select department ,sum(salary) from worker group by department;

-- Group by having

select department, count(department) from worker group by department having count(department)>2;

 
















