--3.上传学生报告成绩触发器
create or replace trigger uploadscore
  before insert or update
  on report 
  for each row
declare
  -- local variables here
begin
  if(:old.r_stage='开题') then 
    update score set score1=:new.r_score where s_num=:old.s_num;
  elsif(:old.r_stage='中期') then 
    update score set score2=:new.r_score where s_num=:old.s_num;
  else 
    update score set score3=:new.r_score where s_num=:old.s_num;
  end if;
end uploadscore;
/
