-- constraints => it mean validate the data based on the condition
-- primary key,
-- unique key, 
-- null, 
-- not null,
-- auto increment,
-- foreign key,
-- check,
-- default
show tables;
use mysqllearning;
create table employeeform(
empid int primary key auto_increment,
empname varchar(100) not null, 
empdept varchar(200) not null,
phone bigint unique key,
age tinyint constraint age_check check(age>=18),
address varchar(255) default "do not provide address"
);
set sql_safe_updates=1;

insert into employeeform(empname,empdept, phone, age) value("abi","cs",9838498789,18);
update employeeform set empname="abi" where empdept="cs";
update employeeform set empname="deiva" where  empid=2;
update employeeform set empdept="bca" where phone=9838498789;

drop table employeeform;
select*from employeeform;

-- ----------------------------------------------------------------------
-- alter drop all constraints
alter table employeeform alter column address drop default;
alter table employeeform modify column address varchar(255) default "do not  provide address";

-- remove and add null ,not null
alter table employeeform modify column empdept varchar(200) not null;

-- auto_increment  add / remove
alter table employeeform modify column empid int; -- to remove auto_increment
alter table employeeform modify column empid int auto_increment; -- add 

-- check command
alter table employeeform drop constraint employeeform_chk_1; -- remove
-- check remove 
alter table employeeform drop constraint age_check;
alter table employeeform drop constraint age_18;

-- add check
alter table employeeform add constraint age_18 check(age>=18);
-- remove unique index
alter table employeeform drop index phone;
-- add 
alter table employeeform add constraint emp_deptunique unique key(empdept);
-- remove primary key
alter table employeeform drop primary key;
-- add primary key
alter table employeeform add primary key (empid);







show create table employeeform;
desc employeeform;

