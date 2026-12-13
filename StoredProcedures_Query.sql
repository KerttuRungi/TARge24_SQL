create Procedure spSearchEmployees
@FirstName nvarchar(100) = NULL,
@LastName nvarchar(100) = NULL,
@Gender nvarchar(50) = NULL,
@Salary int = NULL
As
Begin
	
	Select * from Empoyees where
	(FirstName = @FirstName OR @FirstName IS NULL) AND
	(LastName = @LastName OR @LastName IS NULL) AND
	(Gender = @Gender OR @Gender IS NULL) AND
	(Salary = @Salary OR @Salary IS NULL)
End
GO
use Storedproc;
go

alter procedure spSearchEmployees
@FirstName NVARCHAR(100) = NULL,
@LastName NVARCHAR(100) = NULL,
@Gender NVARCHAR(50) = NULL,
@Salary int = NULL
as
begin
    select * from Employees WHERE
    (FirstName = @FirstName or @FirstName is null) and
    (LastName = @LastName or @LastName is null) and
    (Gender = @Gender or @Gender is null) and
    (Salary = @Salary or @Salary is null)
end;
go

-- teeme uue sp
create procedure spSearchEmployeeBadDynamicSQL
@FirstName NVARCHAR(100) = NULL,
@LastName NVARCHAR(100) = NULL,
@Gender NVARCHAR(50) = NULL,
@Salary int = NULL
as begin

declare @sql nvarchar(max)
set @sql = 'Select * from Employees where 1 = 1'
if(@FirstName is not null)
	set @sql = @sql + 'and FirstName=''' + @FirstName + ''''
if(@LastName is not null)
	set @sql = @sql + 'and LastName=''' + @LastName + ''''
if(@Gender is not null)
	set @sql = @sql + 'and Gender=''' + @Gender + ''''
if(@Salary is not null)
	set @sql = @sql + 'and Salary=''' + @Salary + ''''

	execute sp_executesql @sql
end
go

-- teeme sp mis ei luba sql injectionit
create procedure spSearchEmployeeGoodDynamicSQL
@FirstName NVARCHAR(100) = NULL,
@LastName NVARCHAR(100) = NULL,
@Gender NVARCHAR(50) = NULL,
@Salary int = NULL
as begin

declare @sql nvarchar(max)
declare @sqlParams nvarchar(max)
set @sql = 'Select * from Employees where 1 = 1'

if(@FirstName is not null)
	set @sql = @sql + 'and FirstName=@FN'
if(@LastName is not null)
	set @sql = @sql + 'and LastName=@LN'
if(@Gender is not null)
	set @sql = @sql + 'and Gender=@Gen'
if(@Salary is not null)
	set @sql = @sql + 'and Salary=@Sal'

	execute sp_executesql @sql,
	N'@FN nvarchar(100), @LN nvarchar(100), @Gen nvarchar(100), @Sal int',
	@FN=@FirstName, @LN=@LastName, @Gen=@Gender, @Sal=@Salary
end
go

insert into Employees values ('Mark', 'Hastings', 'Male', 60000)
insert into Employees values ('Steve', 'Pound', 'Male', 45000)
insert into Employees values ('Ben', 'Hoskins', 'Male', 70000)
insert into Employees values ('Philip', 'Hastings', 'Male', 45000)
insert into Employees values ('Mary', 'Lambeth', 'Female', 30000)
insert into Employees values ('Valarie', 'Vikings', 'Female', 35000)
insert into Employees values ('John', 'Stanmore', 'Male', 80000)


