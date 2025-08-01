create table student(
id int identity(0,1),
sname varchar(120),
semail varchar(20)
);

INSERT INTO student VALUES 
('Ali', 'ali@yahoo.com'),
('Fatima', 'fatima@gmail.com'),
('Hassan', 'hassan@hotmail.com'),
('Sara', 'sara@gmail.com'), 
('Zain', 'zain@outlook.com'),
('Ayesha', 'ayesha@gmail.com'),
('Umar', 'umar@yahoo.com'),
('Noor', 'noor@gmail.com'),
('Bilal', 'bilal@edu.pk');


select * from student;

create index student_index
 on student(id);

drop index student.student_index;

create clustered index student_id_index
on student(id);

create nonclustered index student_email_index
on student(semail);

drop index student.student_email_index;





 