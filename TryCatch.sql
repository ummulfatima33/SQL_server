begin try
select 10 / 0;
end try

begin catch
 select ERROR_MESSAGE() as ErrorMessage;
end catch


begin try
select 10 / 0;
end try

begin catch
 select ERROR_NUMBER() as ErrorNumber;
end catch

begin try
select 10 / 0;
end try

begin catch
 select ERROR_LINE() as ErrorLine;
end catch

begin try
select 10 / 0;
end try

begin catch
 select 'ERROR aa gya' as ErrorIN;
end catch


begin try
select 10 / 0;
end try

begin catch
select 'Error chala gya......' as ErrorGaya;
end catch










