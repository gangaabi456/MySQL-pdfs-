create database mysqllearning;
-- command line is written in (mysql workbench)

-- dDl command
-- create=>(Student feedback form)==>name, dept, gmail, rate, date, clg, regno

use mysqllearning; -- going to use this database
create table feedbackform(
studentname varchar(100),
regno bigint,
dept enum("it","cse","ece","eee"),
gmail varchar(50),
rate tinyint,
dates date,
clg varchar(100),
feedback text,
gender char(1)
);

-- dml command
-- insert,update,delete

insert into feedbackform values(
"arun",12345,"IT","developer@gmail.com",5,"2026-08-18","abc collge","good","M"),
("abi",123,"cse","abi@gmail.com",4,"2005-08-20","abcd college","very good","M"),
("abishek",'1236',"cse","abi@gmail.com","4","2005-08-20","abcd college","very very good","M");

insert into feedbackform (studentname,feedback) value("kumar","g00d");


-- dql (select)

select * from feedbackform;

-- --------------------------------------------------------------------------------------------------
-- second day
-- ddl command=>insert update delete
set sql_safe_updates=0;-- this error occur on both updation and deletion 
-- 0 disable safe mode
-- 1 means enable safe mode

update feedbackform set feedback="good class very good" where regno=12345;
update feedbackform set studentname="abi" where regno=12345;
update feedbackform set regno=1 where  regno=12345;
update feedbackform set studentname="deiva" where regno=1;
update feedbackform set regno=2,dept="IT",gmail="coder@gmail.com",rate=4,dates="2006-07-09",clg="abc college",gender="M";
update feedbackform set regno=1,dept="IT",gmail="developer@gmail.com",rate=3,dates="2006-08-29",clg="abc eng college",gender="M" where studentname="deiva";

-- delete command

delete from feedbackform where rate=4;
delete from feedbackform;
delete from feedbackform where regno=12345 and dept="cse";
delete from feedbackform where regno=12345 or dept="cse";


-- task 
update feedbackform set regno=1 where regno=12345;
update feedbackform set regno=2 where regno=123;
update feedbackform set regno=3 where regno=1236;
update feedbackform set gmail="coder@gmail.com" where regno=2;