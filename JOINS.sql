-- JOINS
create database employeejoins;
use employeejoins;

create table employee(
id int primary key,
fname varchar(255),
lname varchar(255),
age int,
emailID varchar(255),
phoneNo int,
city varchar(255)
);

create table client(
id int primary key,
first_name varchar(255),
last_name varchar(255),
age int,
emailID varchar(255),
phoneNo int,
city varchar(255),
empID int,
foreign key(empID) references employee(id) on delete set null
);

create table project(
id int primary key,
empID int,
name varchar(255),
startdate date,
clientID int,
foreign key(empID) references employee(id),
foreign key(clientID) references client(id)
);

INSERT INTO employee (id, fname, lname, age, emailID, phoneNo, city) VALUES
(1, 'Aarav', 'Sharma', 28, 'aarav.sharma@company.com', 9876543210, 'Delhi'),
(2, 'Isha', 'Verma', 32, 'isha.verma@company.com', 9876501234, 'Mumbai'),
(3, 'Rohan', 'Patel', 29, 'rohan.patel@company.com', 9998877665, 'Ahmedabad'),
(4, 'Sneha', 'Rao', 35, 'sneha.rao@company.com', 9876540000, 'Bangalore'),
(5, 'Vikram', 'Singh', 41, 'vikram.singh@company.com', 9812345678, 'Delhi'),
(6, 'Neha', 'Kapoor', 26, 'neha.kapoor@company.com', 9898989898, 'Pune'),
(7, 'Arjun', 'Nair', 33, 'arjun.nair@company.com', 9822001122, 'Chennai'),
(8, 'Priya', 'Gupta', 30, 'priya.gupta@company.com', 9811002200, 'Hyderabad');

ALTER TABLE employee MODIFY phoneNo BIGINT;
ALTER TABLE client MODIFY phoneNo BIGINT;

INSERT INTO client (id, first_name, last_name, age, emailID, phoneNo, city, empID) VALUES
(101, 'Rahul', 'Mehta', 40, 'rahul.mehta@client.com', 9000011111, 'Delhi', 1),
(102, 'Kiran', 'Das', 35, 'kiran.das@client.com', 9000022222, 'Mumbai', 2),
(103, 'Anita', 'Joshi', 38, 'anita.joshi@client.com', 9000033333, 'Bangalore', 4),
(104, 'Suresh', 'Pillai', 45, 'suresh.pillai@client.com', 9000044444, 'Chennai', 7),
(105, 'Meena', 'Garg', 29, 'meena.garg@client.com', 9000055555, 'Pune', NULL),
(106, 'Dev', 'Arora', 42, 'dev.arora@client.com', 9000066666, 'Delhi', 5);

INSERT INTO project (id, empID, name, startdate, clientID) VALUES
(201, 1, 'E-Commerce Website', '2023-01-15', 101),
(202, 2, 'Mobile Banking App', '2023-03-01', 102),
(203, 4, 'AI Chatbot System', '2023-06-10', 103),
(204, 5, 'Healthcare Analytics', '2023-02-20', 106),
(205, 6, 'Food Delivery Platform', '2024-01-05', NULL),
(206, 7, 'Travel Booking Portal', '2023-09-25', 104);

-- new data inserted
INSERT INTO employee (id, fname, lname, age, emailID, phoneNo, city) VALUES
(9, 'Tanvi', 'Agarwal', 27, 'tanvi.agarwal@company.com', '9990001111', 'Kolkata'),
(10, 'Rajat', 'Kumar', 38, 'rajat.kumar@company.com', '8889997777', 'Jaipur'),
(11, 'Kavya', 'Bansal', 31, 'kavya.bansal@company.com', '7778889999', 'Noida'),
(12, 'Deepak', 'Malhotra', 29, 'deepak.malhotra@company.com', '9998887777', 'Surat'),
(13, 'Sonal', 'Deshmukh', 34, 'sonal.deshmukh@company.com', '9090909090', 'Nagpur'),
(14, 'Aditya', 'Chopra', 36, 'aditya.chopra@company.com', '9191919191', 'Kochi'),
(15, 'Rina', 'Sarkar', 25, 'rina.sarkar@company.com', '9898987777', 'Guwahati'),
(16, 'Manav', 'Thakur', 37, 'manav.thakur@company.com', '9876547890', 'Indore');

INSERT INTO client (id, first_name, last_name, age, emailID, phoneNo, city, empID) VALUES
(107, 'Arvind', 'Menon', 44, 'arvind.menon@client.com', '9111112222', 'Kochi', 14),
(108, 'Ruchi', 'Tiwari', 30, 'ruchi.tiwari@client.com', '9222223333', 'Lucknow', 9),
(109, 'Pankaj', 'Yadav', 39, 'pankaj.yadav@client.com', '9333334444', 'Bhopal', 16),
(110, 'Harsha', 'Singh', 26, 'harsha.singh@client.com', '9444445555', 'Patna', 6),
(111, 'Naveen', 'Shetty', 41, 'naveen.shetty@client.com', '9555556666', 'Mangalore', 7),
(112, 'Reema', 'Kapadia', 33, 'reema.kapadia@client.com', '9666667777', 'Surat', 12),
(113, 'Sameer', 'Kaur', 28, 'sameer.kaur@client.com', '9777778888', 'Noida', 11),
(114, 'Aisha', 'Bhat', 31, 'aisha.bhat@client.com', '9888889999', 'Srinagar', 10),
(115, 'Kalyani', 'Patil', 29, 'kalyani.patil@client.com', '9999990000', 'Pune', NULL);

INSERT INTO project (id, empID, name, startdate, clientID) VALUES
(207, 1, 'CRM Dashboard', '2023-08-20', 101),
(208, 2, 'Banking Fraud Detection', '2023-11-10', 102),
(209, 3, 'Online Education Platform', '2024-01-15', NULL),
(210, 4, 'Smart Home Automation', '2023-10-02', 103),
(211, 5, 'HR Payroll System', '2023-04-12', NULL),
(212, 6, 'Restaurant POS System', '2024-02-18', 110),
(213, 7, 'Vehicle Tracking System', '2023-09-09', 111),
(214, 8, 'Digital Marketing Tool', '2023-12-25', NULL),
(215, 9, 'Online Grocery App', '2024-03-12', 108),
(216, 10, 'Hotel Booking System', '2023-07-01', 114),
(217, 11, 'Inventory Management', '2024-01-10', 113),
(218, 12, 'Customer Feedback Analyzer', '2024-02-22', 112),
(219, 13, 'Cybersecurity Monitoring', '2024-04-05', NULL),
(220, 14, 'Video Streaming Platform', '2023-05-20', 107);

-- INNER JOIN
-- Enlist all the employees ID's, names along with the Project allocated to them
select e.id,e.fname,e.lname,p.id,p.name from employee as e INNER JOIN project as p
on e.id=p.empID;

select e.id,e.fname,e.lname,p.id,p.name from employee as e , project as p
where e.id=p.empID; -- can write inner join like this also

select * from employee as e INNER JOIN project as p
on e.id=p.empID; -- gives all the columns

-- fetch out all the employee id's and their contact details
-- who have been working from kolkata with thier clients name working in lucknow.
select e.id,e.emailID,e.phoneNO,c.first_name,c.last_name from employee as e inner join client as c on e.id = c.empID where e.city = 'kolkata'AND c.city = 'lucknow';
select * from client;

-- LEFT JOIN practical usage
-- Fetch out each project allocated to each employee
select * from employee as e left join project as p on e.id = p.empID;

-- Right Join
-- List out all the projects along with the employee's name and their respective allocated 
-- email id
select p.id,p.name,e.fname,e.lname,e.emailID from employee as e
right join project as p on e.id = p.empID;

-- cross join
-- list out all the combinations possibel for the employee's name and projects that can exist.
select e.fname,e.lname,p.id,p.name from employee as e cross join project as p;


-- SUBQUERIES
-- WHERE CLAUSE same table
-- employees with age>30
-- can also do
select * from employee where age > 30;
-- for understanding subqueries
select* from employee where age in (select age from employee where age>30);
-- inner qureies bring those ages which are greater than 30 in set
-- outer query checks if the age is present in that set or list

-- Where clause different table
-- emp details working in more than 1 project.
select * from employee where id in(
select empID from project group by empID having count(empID)>1
);
-- getting those empId from project 1 whose count is greater than one
-- then fetching the corresponding list of id from employee matching the empID list

-- single value subqurey
-- emp details having age > avg(age)
select * from Employee where age>(select avg(age) from Employee);

select avg(age) from Employee;

-- From clause -- derived tables (must have derived alias)
-- select max age person whose first name has 'a'
select max(age) from (select * from Employee where fname like '%a%') as temp;


-- Corelated subquery
-- Find third oldest employee
Select * from employee e1
where 3= (
Select count(e2.age) From employee e2
where e2.age>=e1.age);
-- outer query ki ek value ke liye inner query ek baar chalegi completely
 
-- view
select * from employee;

-- creating a view
CREATE VIEW custom_view AS SELECT fname, age FROM Employee;  


-- Viewing from view
select * from custom_view;

-- ALTERING THE view
ALTER VIEW custom_view AS SELECT fname, lname, age FROM employee;

-- DROPPING THE VIEW
DROP VIEW IF EXISTS custom_view;



