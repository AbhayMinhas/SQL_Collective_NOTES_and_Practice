create table account(id int primary key,
name varchar(255) unique,
balance int,
constraint acc_balance_chk check(balance > 1000)
);

use temp;

insert into account(id,name,balance) values(1,'A',10000);
insert into account(id,name,balance) values(2,'A',10000);
insert into account(id,name,balance) values(2,'B',100);
-- check constraint acc_balance_chk is violated

create table account(
id int primary key,
name varchar(255) unique,
balance int not null default 0

);

insert into account(id,name) values(2,'B');

-- add new column 
alter table account add  interest float not null default 0;

-- modify
alter table account modify interest double not null default 0;
desc account; -- describe account

-- change column -- rename the column
alter table account change column interest   saving_interest float not null default 0;

-- drop cloumn 
alter table account drop column saving_interest;

-- rename the table
alter table account rename to account_details; 
-- drop table
DROP table account;
select * from account;



insert into customer(id,cname,address,gender,city,pincode)
values(1,'Ram Kumar3','Dilbagh Nagar','M','Jalandhar',NULL);
-- we can also add multiple values with comma seperated

-- provide values in sequence no need for schema description
insert into customer values(1,'abhay minhas','punjab','m','punjab',144404);

-- add specific values -- if not specified default value is null
insert into customer(id,cname) values(121,"bob");

-- update 
update customer set address="Mumbai",Gender="M" Where id= 121;

-- update multiple rows
set sql_safe_updates = 0; -- mysql do not allow the update of all the data at once as it can be virus or threat
set sql_safe_updates = 1;
update customer set pincode=1100000;
update customer set pincode=pincode+1;

-- delete
DELETE FROM Customer Where id = 121;
-- delete whole table with delete command
delete from customer; -- do not work in safe mode


select * from customer;
Create table Customer(
id integer primary key,
cname varchar(225),
address varchar(225),
gender varchar(225),
city varchar(225),
Pincode int
);

Create table order_details(
order_id integer primary key,
delivery_date date,
cust_id int,
foreign key(cust_id) references customer(id) on delete cascade
);
Create table order_details(
order_id integer primary key,
delivery_date date,
cust_id int,
foreign key(cust_id) references customer(id) on delete set null
);
select * from order_details;

delete from customer where id=1;


insert into Order_details values(3,'2019-03-11',1);-- cannot delete a parent row a foreign key constraint fail
insert into Order_details values(4,'2019-03-12',1);

select * from customer;
-- Replace -- giving primary key is important to give exact match
replace into customer(id,city) values(1,'colony');
replace into customer(id,city) values(1333,'colony');
replace into customer set id=1300,cname='mac',city='new york';
replace into customer(id,cname,city) select id,cname,city  from customer where id = 1300;