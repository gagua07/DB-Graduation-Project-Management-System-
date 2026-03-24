--4.创建成绩查询存储过程
create or replace procedure check_score(op varchar2,
                                        snum student.s_num%type,
                                        tnum teacher.t_num%type,
                                        class student.s_class%type,
                                        department student.college%type)
is
grade CJ_view%rowtype;
cursor c_t is select * from CJ_view where s_num in(select s_num from distribution_list where t_num=tnum);
cursor c_c is select * from CJ_view where s_class=class;
cursor c_d is select * from CJ_view where college=department;                                       
begin
  if(op='个人') then
  select * into grade from CJ_view where s_num=snum;
  dbms_output.put_line(grade.s_num||','||grade.s_name||','||grade.college||','||grade.major||','
  ||grade.s_class||','||grade.t_topic||','||grade.score1||','||grade.score2||','||grade.score2||','
  ||grade.score3||','||grade.score4);
  
  elsif(op='教师') then
  open c_t;
  loop
    fetch c_t into grade;
    exit when c_t%notfound;
    dbms_output.put_line(grade.s_num||','||grade.s_name||','||grade.college||','||grade.major||','
    ||grade.s_class||','||grade.t_topic||','||grade.score1||','||grade.score2||','||grade.score2||','
    ||grade.score3||','||grade.score4);
    end loop;
    close c_t;
    
  elsif(op='系别') then
  open c_d;
  loop
    fetch c_d into grade;
    exit when c_d%notfound;
    dbms_output.put_line(grade.s_num||','||grade.s_name||','||grade.major||','||grade.s_class||
    ','||grade.t_topic||','||grade.score1||','||grade.score2||','||grade.score2||','||grade.score3
    ||','||grade.score4);
    end loop;
    close c_d;
    
  elsif(op='班级') then
  open c_c;
  loop
    fetch c_c into grade;
    exit when c_c%notfound;
    dbms_output.put_line(grade.s_num||','||grade.s_name||','||grade.t_topic||','||grade.score1||','
    ||grade.score2||','||grade.score2||','||grade.score3||','||grade.score4);
    end loop;
    close c_c;
    
    end if;
  
end check_score;
/
