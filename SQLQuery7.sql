create database vms;

create table company(
id int primary key identity(1,1),
cname varchar(120)
);


create table visitors(
id int primary key identity(1,1),
vname varchar(120),
vemail varchar(20),
companyid int references company(id)
);


insert into company values('GFC'),('PIA'),('UBL'),('Engro'),('HBL');

INSERT INTO visitors VALUES 
('fatima','fatima@gmail.com',3,'Khi'),
('ahmed','ahmed@gmail.com',5,'Lhr'),
('sana','sana@yahoo.com',2,'Quetta'),
('usman','usman@hotmail.com',4,'UAE'),
('zara','zara@gmail.com',1,'India'),
('ali','ali@outlook.com',3,'Lhr'),
('ayesha','ayesha@yahoo.com',2,'Quetta'),
('bilal','bilal@gmail.com',2,'Dubai'),
('hina','hina@hotmail.com',1,'Lhr'),
('taha','taha@yahoo.com',4,'Quetta'),
('komal','komal@gmail.com',3,'USA'),
('farhan','farhan@outlook.com',2,'Khi'),
('maria','maria@gmail.com',5,'Quetta'),
('junaid','junaid@yahoo.com',1,'Lhr'),
('erum','erum@hotmail.com',3,'Quetta');


ALTER TABLE visitors ADD city VARCHAR(20);

truncate table visitors;

select * from company;
select * from visitors;

select * from visitors join company On
visitors.companyid = company.id;

select vname,vemail,city,cname from visitors join company On
visitors.companyid = company.id;











