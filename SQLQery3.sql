create database db_aptech;

use db_aptech;

create table course(
id int PRIMARY KEY IDENTITY (1,1),
cname varchar(12)
);

INSERT INTO course VALUES ('ADSE'),('HDSE'),('SBTE'),('STC');

select * from course;

create table student(
id int PRIMARY KEY IDENTITY (1,1),
sname varchar(50),
semail varchar(20) unique,
course_id  int references course(id)
);

INSERT INTO student VALUES 
('Amna','amna@gmail.com',3);

INSERT INTO student VALUES 
('Ali', 'ali@yahoo.com', 2),
('Fatima', 'fatima@gmail.com', 1),
('Hassan', 'hassan@hotmail.com', 3),
('Sara', 'sara@gmail.com', 2), 
('Zain', 'zain@outlook.com', 1),
('Ayesha', 'ayesha@gmail.com', 3),
('Umar', 'umar@yahoo.com', 2),
('Noor', 'noor@gmail.com', 1),
('Bilal', 'bilal@edu.pk', 3);

select * from student;

select * from student join course
ON student.course_id = course.id;

select sname,semail,cname from student join course 
On student.course_id = course.id;

create table employee(
 id int primary key identity(1,1),
 ename varchar(50)
);

INSERT INTO employee VALUES ('usman'),('umar'),('ali'),('abu bakar');

select * from tbl_employee;

alter table employee add email varchar(20);
alter table employee alter column email varchar(120);
alter table employee drop column email;

execute sp_rename 'employee' ,'tbl_employee';
execute sp_renamedb 'db_aptech' ,'aptech_db';
execute sp_rename 'tbl_employee.ename' ,'emp_name';









drop table course