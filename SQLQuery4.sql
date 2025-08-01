
Create database db_joins;
use db_joins;

create table course(
id int PRIMARY KEY IDENTITY (1,1),
cname varchar(12)
);

INSERT INTO course VALUES ('ADSE'),('HDSE'),('SBTE'),('STC');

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
select * from course;

Select * from student join course On
student.course_id = course.id;

Select student.sname, student.semail, course.cname
FROM student inner join course  ON
student.course_id = course.id
Where course.cname = 'SBTE';

SELECT * FROM student right join course On
student.course_id = course.id;

SELECT * FROM student left join course On
student.course_id = course.id;

SELECT * FROM student  CROSS JOIN course;


create table city(
id int  primary key identity(1,1),
cityname varchar(50)
);
SELECT * FROM city;

alter table student add city_id int;


INSERT INTO course VALUES ('CPISM'),('DISM');
INSERT INTO student VALUES ('ubaid','ubaid@gmail.com',6),('raza','raza@gmail.com',5);
UPDATE student set course_id=4 where id =  9;

INSERT INTO city VALUES ('Quetta'),('Islamabad'),('Multan'),('Karachi'),('Sargodha');

update student set city_id = 3 WHERE id =1;
update student set city_id = 5 WHERE id =2;
update student set city_id = 1 WHERE id =3;
update student set city_id = 2 WHERE id =4;
update student set city_id = 4 WHERE id =5;
update student set city_id = 2 WHERE id =6;
update student set city_id = 3 WHERE id =7;
update student set city_id = 3 WHERE id =8;
update student set city_id = 1 WHERE id =9;
update student set city_id = 2 WHERE id =10;
update student set city_id = 1 WHERE id =11;
update student set city_id = 3 WHERE id =12;

Select * from student 
join course on student.course_id = course.id
join city on student.city_id = city.id;

Select student.sname, course.cname, city.cityname from student
 join course On student.course_id = course.id
 join city On student.city_id = city.id;

 Select student.sname, course.cname, city.cityname from student
 join course On student.course_id = course.id
 join city On student.city_id = city.id
 Where cityname ='Quetta' AND cname = 'STC';


































































































































