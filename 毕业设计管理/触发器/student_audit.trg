--2.修改学生毕设是否通过触发器
create or replace trigger student_audit
  before insert or update
  on score 
  for each row
declare
  score4 score.score1%type;
begin
  score4:=:new.score1*0.2+:new.score2*0.3+:new.score3*0.5;
  if(score4>=60) then 
    update student set student.s_audit=1 where student.s_num=:new.s_num;
  else
    update student set student.s_audit=0 where student.s_num=:new.s_num;
  end if; 
end student_audit;
/
