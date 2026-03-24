--3.创建选题查询存储过程
create or replace procedure check_selection(op varchar2,
                                            tnum teacher.t_num%type,
                                            department student.college%type)
is
s_task XT_view%rowtype;
cursor c_t is select * from XT_view where t_num=tnum;
cursor c_d is select * from XT_view where college=department;
begin
  if(op='教师') then
  open c_t;
  loop
    fetch c_t into s_task;
    exit when c_t%notfound;
    dbms_output.put_line(s_task.s_num||','||s_task.s_name||','||s_task.college||','
    ||s_task.major||','||s_task.s_class||','||s_task.t_id||','||s_task.t_topic);
    end loop;
    close c_t;
    
  elsif(op='系别') then
  open c_d;
  loop
    fetch c_d into s_task;
    exit when c_d%notfound;
    dbms_output.put_line(s_task.s_num||','||s_task.s_name||','||s_task.major||','||
    s_task.s_class||','||s_task.t_id||','||s_task.t_topic||','||s_task.t_num||','||
    s_task.t_name);
    end loop;
    close c_d;
    
   end if;
  
end check_selection;
/
