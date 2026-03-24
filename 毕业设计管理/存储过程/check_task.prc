--5.创建课题信息存储过程
create or replace procedure check_task(num in task.t_num%type)
is
v_id task.t_id%type;
v_topic task.t_topic%type;
v_type task.t_type%type;
v_description task.t_description%type;
v_request task.t_request%type;
cursor c2 is
select t_id,t_topic,t_type,t_description,t_request
from task
where t_num=num and t_audit=1;
begin
open c2;
loop
  fetch c2 into v_id,v_topic,v_type,v_description,v_request;
  exit when c2%notfound;
  dbms_output.put_line(v_id||','||v_topic||','||v_type||','||v_description||','||v_request);
 end loop;
 close c2;
end check_task;
/
