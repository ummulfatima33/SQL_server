create procedure get_insert_visitors

@vname varchar(120), @vemail varchar(20),
@compamyid int, @city varchar(20)

AS
Begin
 Insert into visitors values
 (@vname ,@vemail ,@compamyid , @city)
 End;

 execute get_insert_visitors 'mushtaq','mushtaq@gmail.com',3,'islamabad';

 select * from visitors;