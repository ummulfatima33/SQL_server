create procedure sp_get_singal_data 
@visitorid int
AS
Begin
select * from visitors where id = @visitorid
End;

execute sp_get_singal_data 3; 
execute sp_get_singal_data 13; 

