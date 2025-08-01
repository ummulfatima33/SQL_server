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
('fatima','fatima@gmail.com',3),
('ahmed','ahmed@gmail.com',5),
('sana','sana@yahoo.com',2),
('usman','usman@hotmail.com',4),
('zara','zara@gmail.com',1),
('ali','ali@outlook.com',3),
('ayesha','ayesha@yahoo.com',2),
('bilal','bilal@gmail.com',2),
('hina','hina@hotmail.com',1),
('taha','taha@yahoo.com',4),
('komal','komal@gmail.com',3),
('farhan','farhan@outlook.com',2),
('maria','maria@gmail.com',5),
('junaid','junaid@yahoo.com',1),
('erum','erum@hotmail.com',3)

truncate table visitors;

select * from company;
select * from visitors;

select * from visitors join company On
visitors.companyid = company.id;

select vname,vemail,cname from visitors join company On
visitors.companyid = company.id;









