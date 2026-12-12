-- aggregate function 
-- min , max, avg, sum, count
-- group by, order by,
-- where(if we need to update or add someting particularly for that we use where) or having(used after group by)

use abccompancy;
insert into staff_table(staff_id,staff_name) value(106,gangs);
select*from staff_table;

-- check which person getting lowest salary
select min(staff_salary) from staff_table;
select *from staff_table where staff_salary=34000;

-- to check highest salary 
select max(staff_salary),staff_role from staff_table group by staff_role;
select max(staff_salary),staff_role from staff_table group by staff_role having max(staff_salary)<78000 and max(staff_salary)>55000;

select max(staff_salary),staff_doj from staff_table group by staff_doj
having max(staff_salary)<78000 and max(staff_salary)>55000;

select *from staff_table where staff_salary=78000;

-- written by me
select max(staff_salary),staff_role,staff_name,staff_id from staff_table group by staff_role,staff_name,staff_id;

-- sum
select sum(staff_salary) from staff_table;
select sum(staff_salary) as total_salary from staff_table;
select sum(staff_salary) as total_salary,staff_role from staff_table group by staff_role;

-- avg
select avg(staff_salary) from staff_table;
select avg(staff_salary), staff_role from staff_table group by staff_role;
select avg(staff_salary) as avg_salary, staff_role  from staff_table group by staff_role;

-- count
select count(*) from staff_table;

-- order by
select*from staff_table order by staff_name desc;
desc staff_table;

-- limit
select *from staff_table limit 5,10;  -- start limit, how many values




