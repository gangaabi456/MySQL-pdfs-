-- functions
-- deterministic function and non-deterministic function
-- deterministic fucntion --> same variable is assigned (if we call a variable it gives same result again and again)
--              it returns sama result

-- non deterministic function
--         it returns differently
use abccompancy;
delimiter //
create function staff_details(ids int) 
returns varchar(255)
deterministic
begin 
declare result varchar(255);
select concat(staff_name,"  ",length(staff_name),"  ",staff_salary) into result from staff_table where id=ids;
return result;
end //
delimiter  ;

select staff_details(id) from staff_table;

use joins;
delimiter //
create function students_information(ids int)
returns varchar(255)
deterministic
begin
declare result varchar(255);
select concat(sud_name,"   ", length(stu_name)) into result from student where sud_id=ids;
return result;
end //
delimiter  ;

select students_information(ids) from student;
drop function students_information;


delimiter //
create function adds(a int, b int)
returns bigint
no sql
not deterministic
begin
return a+b;
end //
delimiter  ;

select adds(90,70);


delimiter //
create function multi(a bigint,b bigint)
returns bigint
no sql 
not deterministic
begin
return a*b;
end //
delimiter  ;

select multi(90,90);

delimiter //
create function arithmetic(a bigint,b bigint)
returns bigint
deterministic
begin
return ((a+b),(a-b),(a*b),(a/b),(a%b));
end //
delimiter  ;
select arithmetic(10,8);

drop function arithmetic;

delimiter //
create function random_row()
returns varchar(255)
reads sql data
not deterministic
begin
declare output varchar(255);
select concat(staff_name, "  ", staff_role, "  ", staff_salary) into output from staff_table where id=floor(rand()*105+1);
return output;
end //
delimiter  ;
select random_row();


select adds(id,id) from staff_table;
