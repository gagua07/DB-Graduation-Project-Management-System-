--5.1.1建表
----1．建立管理员表
create table administrator
(a_num varchar2(20) primary key,
a_nume varchar2(40),
a_phone varchar2(20),
a_password varchar2(20));
--2．建立学生表
create table student
(s_num varchar2(20) primary key,
s_name varchar2(40),
s_sex varchar2(10) check(s_sex='男' or s_sex='女'),
s_age number(5),
s_class varchar2(20),
college varchar2(40),
major varchar2(40),
s_time date,
s_politic varchar2(20),
s_phone varchar2(20),
s_email varchar2(20),
s_password varchar2(20)
s_nation varchar2(40)
s_audit number(1) check(s_audit=1 or s_audit=0));
--3．建立教师表
create table teacher
(t_num varchar2(20) primary key,
t_name varchar2(40),
t_sex varchar2(10) check(t_sex='男' or t_sex='女'),
t_professionTitle varchar2(20),
college varchar2(40),
t_phone varchar2(20),
t_research varchar2(40),
t_email varchar2(20),
t_password varchar2(20));
--4．建立课题表
create table task
(T_id varchar2(20) primary key,
t_num references teacher(t_num),
T_topic varchar2(60),
T_type varchar2(40),
T_description varchar2(400),
T_request varchar2(400),
T_time date,
T_audit number(1) check(T_audit=1 or T_audit=0));
--5．建立分配名单表
create table distribution_list
(d_id number(5) primary key,
college varchar2(40),
major varchar2(40),
s_num varchar2(20) references student(s_num),
s_name varchar2(40),
t_num varchar2(20) references teacher(t_num),
t_name varchar2(40));
--6．建立选题表
create table selection_list
(t_id varchar2(20),
t_topic varchar2(40),
s_num varchar2(20),
s_name varchar2(40),
college varchar2(40),
primary key(T_id,s_num),
foreign key (T_id )references task(T_id),
foreign key (s_num) references student(s_num));
--7．建立进度表
create table schedule
(p_id number(10) primary key,
p_time date,
s_num varchar2(20) references student(s_num),
s_name varchar2(40),
p_content varchar2(500));
--8．建立报告表
create table report
(r_id varchar2(20) primary key,
r_title varchar(80),
s_num varchar2(20) references student(s_num),
s_name varchar2(40),
r_stage varchar2(10) check (r_stage='开题' or r_stage='中期' or r_stage='答辩'),
r_remark varchar2(400),
r_score number(4),
r_time date,
r_path varchar2(100));
--9．建立留言表
create table message
(m_id varchar2(20) primary key,
m_name varchar2(40),
m_rname varchar2(40),
m_time date,
m_content varchar2(400),
m_rtime date,
m_rcontent varchar2(400));
--10．建立公告表
create table notice
(n_id varchar2(20) primary key,
n_title varchar2(100),
n_content varchar2(1000),
n_time date,
a_num varchar2(20) references administrator(a_num));
--11．建立成绩表
create table score
(s_num varchar2(20) ,
T_id varchar2(20) ,
score1 number(4) check(score1>=0),
score2 number(4) check(score2>=0),
score3 number(4) check(score3>=0),
primary key(s_num,T_id),
foreign key (s_num) references student(s_num),
foreign key (T_id) references task(t_id));
--5.1.2创建视图
----1.教师基本信息
create view JS_view
as
select t_num,t_name,t_sex,t_professionTitle,college,t_phone,t_email,t_research
from teacher;
--2.学生基本信息
create view XS_view
as
select s_num,s_name,s_age,s_class,college,major,s_phone,s_email
from student;
--3.未选题或没有录取学生
create view notselect_view
as
select s_num,s_name,college,major,s_class
from student
where s_num not in
(select s_num
from selection_list);
--4.毕业设计未通过学生
create view notpass_view
as
select s_num,s_name,college,major,s_class
from student
where s_audit=0;
--5.成绩单
create view    CJ_view(s_num,s_name,college,major,s_class,t_topic,score1,score2,score3,score4)
as
select student.s_num,student.s_name,student.college,student.major,s_class,t_topic,score1,  score2,score3,score1*0.2+score2*0.3+score3*0.5
from student,score,selection_list
where student.s_num=score.s_num and student.s_num=selection_list.s_num;
--6.选题情况
create view XT_view 
as
select student.s_num,student.s_name,student.college,student.major,student.s_class,T_id,t_topic,t_num,t_name
from student,selection_list,distribution_list 
where student.s_num=selection_list.s_num and student.s_num=distribution_list.s_num; 
--5.1.3创建索引
----创建题目索引：
create unique index index_topic on task (t_topic);
