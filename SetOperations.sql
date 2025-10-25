-- set operation
create database setOperations;
use setOperations;
create table Dept1(
empid int primary key,
name varchar(255),
role varchar(255)
);
create table Dept2(
empid int primary key,
name varchar(255),
role varchar(255)
);

insert into dept1 values (1,'A','engineer'),
(2,'B','salesman'),
(3,'C','manager'),
(4,'D','salesman'),
(5,'E','engineer');
select * from dept1;

insert into dept2 values(3,'C','manager'),
(6,'F','marketing'),
(7,'G','salesman');
select * from dept2;

-- set operations

-- list out all the employees in the company
select * from dept1
UNION
select * from dept2;

-- list out all the employees int all departments who work as salesman
select * from dept1 where role = 'salesman'
UNION
select * from dept2 where role = 'salesman';

-- list out all the employees who work form both the departments.
-- intersection
select * from dept1 INNER JOIN dept2 using(empid);
select dept1.* from dept1 INNER JOIN dept2 using(empid); -- with correct no of columns for set

-- List out all the employees working in dept1 but not in dept2.
-- MINUS
select dept1.* from dept1 left join dept2 using(empid)
where dept2.empid is null;


