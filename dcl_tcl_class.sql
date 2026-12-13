-- dcl and tcl 
use mysqllearning;
-- rollback and savepoint,commit
start transaction;
insert into feedbackform(regno,gmail) value("145","newcoder@gmail.com");
savepoint firsts;
insert into feedbackform(regno,gmail) value("908","newdevelopper@gmail.com");
savepoint seconds;
set sql_safe_updates=0;
update feedbackform set gmail="ganga@gmail.com" where regno=908;
savepoint thirds;
rollback to firsts;
rollback to seconds;
rollback to seconds;
-- commit -- if it is used it is not able to change previous state

select * from feedbackform;
-- ---------------------------------------------------------------------------------------------------------------------------------------
-- dcl(data query language)
-- grant ( you will give the permission)
-- revoke ( cut the permission)

grant select,insert on feedbackform to "client server20";

revoke select on feedbackform from "client server20";