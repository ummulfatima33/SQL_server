select * from products;
select * from product_backup;


begin transaction 

insert into products values('abccddd',233033);
delete  from products where id = 7

rollback transaction
commit transaction
