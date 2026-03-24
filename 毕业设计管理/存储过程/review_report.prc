--2.创建报告评阅存储过程
create or replace procedure review_report
                            (num in report.s_num%type,
                            stage in report.r_stage%type,
                            score in report.r_score%type,
                            remark in report.r_remark%type)
is
begin
  update report 
  set r_score=score,r_remark=remark
  where s_num=num and r_stage=stage;
  commit;
end review_report;
/
