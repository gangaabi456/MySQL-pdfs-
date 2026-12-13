use mysqllearning;
-- ddl command
-- create alter drop truncate rename
-- alter command 
-- adding new column
alter table feedbackform add column phoneno bigint;
-- addding multiple command at a same time
alter table feedbackform add column age tinyint, add column address text;
select *from feedbackform;
alter table feedbackform add column dob text after dept;
alter table feedbackform add column village text first;
show tables;
alter table feedbackform rename column village to `city village`;
alter table feedbackform rename column gmail to `rate`,rename column rate to `gmail`;
desc feedbackform;
alter table feedbackform modify column gender varchar(50);

-- change command both coulmn name and data types
alter table feedbackform change column gender studentgender char(1);
desc feedbackform;

-- drop command

drop database ganga;

show databases;
show tables;
truncate feedbackform;
alter table feedbackform drop column address;
select* from feedbackform;
alter table feedbackform drop column studentgender;
-- truncate

insert into feedbackform values ("ariyalur","a","1","it","2004-02-23","abc@gmail.com",5,"2093-09-09","abc eng","good",1234567889,20),("ari","b","2","it","2036-09-22","coderc@gmail.com",5,"2003-08-09","abc eng"," very good",1286867889,20);
insert into feedbackform values("ariyalur","c","3","cse","2005-12-24","coder@gmail.com",4,"2093-09-09","abc eng","good",1234379847889,21),("ari","d","4","eee","2006-09-22","abc@gmail.com",3,"2093-09-09","abc eng","good",12345658789,22);
select*from feedbackform;
select dob,dept from feedbackform;
select regno,dept,gmail from feedbackform where regno=1 and dept="it";
select regno,dept,dob,rate from feedbackform where dept="eee" and rate=4;
truncate feedbackform;

