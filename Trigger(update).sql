

create trigger after_update 
On products
After update 
AS
Begin
declare @id int;
declare @name varchar(120);
declare @price int;

Select @id = id from inserted;
Select @name = pname from inserted;
Select @price = pprice from inserted;

INSERT INTO product_backup (id, backup_name, backup_price)
values (@id,@name,@price);
End










