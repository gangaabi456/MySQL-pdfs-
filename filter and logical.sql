-- filter (between, not in, in, and , or, xor) and logical (<=,=<,!=,<,>,=)
use abccompancy;
select*from staff_table where id between 1 and 10;

select*from staff_table where staff_salary between 30000 and 50000;

-- use of in--------->   (=) only displays particluar id=1,
-- but if we use id(1,3,4,5) it displays all the fields in the table
select*from staff_table where id in(1,5,10,20);

-- not in ------> what we mentioned expect that everything will displayed
select*from staff_table where id not in(5,20,60);

-- or | and
select*from staff_table where id=88 and staff_role="developer";
select*from staff_table where id=45 or staff_role="developer";
-- xor (same means false ..so it does not display the row)
select*from staff_table where id=45 xor staff_role="intern";

-- logical
-- !=(not able to give multiple field like (in and not in) )
select*from staff_table where id !=90 xor id!=95 xor id!=100;
select*from staff_table where staff_role="hr" and staff_salary=60000;



