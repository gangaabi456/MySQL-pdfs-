use abccompancy;
-- aggregate functions
select sum(staff_salary) from staff_table;
select avg(staff_salary), staff_role from staff_table group by staff_role;
select count(Staff_salary),staff_role from staff_table group  by staff_role;

-- window functions
select*,row_number() over( order by staff_name desc) as  `unique number` from staff_table;
select*,rank() over( order by staff_role) from staff_table order by staff_role;
select*from(select*,dense_rank() over(partition by staff_role order by staff_salary desc) as staff_rank from staff_table) x where staff_rank<=3 ;

-- views 
create view display_emp as select staff_name, staff_role, staff_salary from staff_table;
create view high_paid_employee as  select staff_name, staff_role,staff_salary  from staff_table where staff_salary>50000;

-- constraints
create table students ( student_id int primary key auto_increment, student_name varchar(200) not null, sph_no int(10) unique key);
desc students;