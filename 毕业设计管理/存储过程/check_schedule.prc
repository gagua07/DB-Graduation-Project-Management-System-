--1.创建学生进度存储过程
create or replace procedure check_schedule(num in schedule.s_num%type)
is
v_name schedule.s_name%type;
v_time schedule.p_time%type;
v_content schedule.p_content%type;
cursor c1 is
select s_name,p_time,p_content
from schedule
where s_num=num;
begin
  open c1;
  loop
    fetch c1 into v_name,v_time,v_content;
    exit when c1%notfound;
    dbms_output.put_line(num||','||v_name||','||v_time||','||v_content);
   end loop;
   close c1; 
end check_schedule;
/
