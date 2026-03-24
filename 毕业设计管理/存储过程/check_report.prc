--6.创建学生报告存储过程
create or replace procedure check_report(num in report.s_num%type,stage in report.r_stage%type)
is
v_id report.r_id%type;
v_title report.r_title%type;
v_name report.s_name%type;
v_path report.r_path%type;
v_time report.r_time%type;
begin
  select r_id,r_title,s_name,r_path,r_time
  into v_id,v_title,v_name,v_path,v_time
  from report
  where s_num=num and r_stage=stage;
  dbms_output.put_line(v_id||','||v_title||','||num||','||v_name||','||v_path||'.'||v_time);
  
end check_report;
/
