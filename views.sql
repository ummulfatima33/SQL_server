

create database db_mobile;

create table products(
id int primary key identity(1,1),
pname varchar(100),
pprice int
);

create table product_backup(
id int,
backup_name varchar(100),
backup_price int
);

insert into products values 
('I Phone 15 Pro Max',550000),
('Vivo V-40',65000),
('Samsung Galaxy S 22 Ultra',250000)

update products set pprice =300000 where id= 1
update products set pname = 'Tecno 12' where id= 4

select * from products;
select * from product_backup;
