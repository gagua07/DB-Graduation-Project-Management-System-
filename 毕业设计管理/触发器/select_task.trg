--1.自动在成绩单上添加已选题学生
create or replace trigger select_task
  after insert
  on selection_list 
  for each row
declare
  -- local variables here
begin
  insert into score(s_num,t_id) values(:new.s_num,:new.t_id);
end select_task;
/
