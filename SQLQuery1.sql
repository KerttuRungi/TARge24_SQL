-- 1tund 26.02.25
--loome db
crEaTE database TARge24

--db valimine
use TARge24

-- db kustutamine
drop database TARge24

-- 2tund 05.03.2025

--tabeli loomine
create table Gender
(
Id int not null primary key,
Gender nvarchar(10) not null
)

--andmete sisestamine
insert into Gender (Id, Gender)
values (2, 'Male')
insert into Gender (Id, Gender)
values (1, 'Female'),
(3, 'Unknown')

--vaatame tabeli andmeid
select * from Gender

create table Person
(
Id int not null primary key,
Name nvarchar(30),
Email nvarchar(30),
GenderId int
)

--andmete sisestamine
insert into Person (Id, Name, Email, GenderId)
values (1, 'Superman', 's@s.com', 2),
(2, 'Wonderwoman', 'w@w.com', 1),
(3, 'Batman', 'b@b.com', 2),
(4, 'Aquaman', 'a@a.com', 2),
(5, 'Catwoman', 'c@c.com', 1),
(6, 'Antman', 'ant"ant.com', 2),
(8, NULL, NULL, 2)

select * from Person

--v��rv�tme �henduse loomine kahe tabeli vahel
alter table Person add constraint tblPerson_GenderId_FK
foreign key (GenderId) references Gender(Id)

--- kui sisestad uue rea andmeid ja ei ole sisestanud GenderId alla v��rtust, siis
--- see automaatselt sisestab sellele reale v��rtuse 3 e nagu meil on unknown
alter table Person
add constraint DF_Person_GenderId
default 3 for GenderId

select * from Person

insert into Person (Id, Name, Email)
values (7, 'Spiderman', 'spider@s.com')

--piirangu kustutamine
alter table Person
drop constraint DF_Person_GenderId

--lisame veeru
alter table Person
add Age nvarchar(10)

--lisame nr piirangu vanuse sisestamisel
alter table Person
add constraint CK_Person_Age check (Age > 0 and Age < 155)

-- rea kustutamine
delete from Person where Id = 8

select * from Person

--kuidas uuendada andmeid
update Person
set Age = 19
where Id = 7

select * from Person

--lisame veeru juurde
alter table Person
add City nvarchar(50)

-- k]ik, kes elavad Gothami linnas
select * from Person where City = 'Gotham'
-- k�ik, kes ei ela Gothamis
select * from Person where City != 'Gotham'
select * from Person where City <> 'Gotham'

-- n�itab teatud vanusega olevaid inimesi
select * from Person where Age = 100 or Age = 45 or Age = 19
select * from Person where Age in (100, 45, 19)

-- n�itab teatud vanusevahemikus olevaid inimesi
select * from Person where Age between 27 and 31

-- wildcard e n�itab k�ik g-t�hega linnad
select * from Person where City like 'g%'
select * from Person where City like '%g%'

--n�itab k�iki, kellel ei ole @-m�rki emailis
select * from Person where Email not like '%@%'

-- n'tiab k�iki, kellel on emailis ees ja peale @-m�rki ainult �ks t�ht
select * from Person where Email like '_@_.com'

-- k�ik, kellel nimes ei ole esimene t�ht W, A, S
select * from Person where Name Like '[^WAS]%'
select * from Person

--k�ik, kes elavad Gothamis ja New Yorkis
select * from Person where City in ('Gotham','New York')

--- k�ik, kes elavad v�lja toodud linnades ja on nooremad 
--  kui 30 a 
select * from Person where (City = 'Gotham' or City = 'New York')
and Age < 30

-- kuvab t�hestikulises j�rjekorras inimesi ja v�tab aluseks nime
select * from Person order by Name
-- kuvab vastupidises j�rjestuses
select * from Person order by Name desc

-- v�tab kolm esimest rida
select top 3 * from person

-- kolm esimest, aga tabeli j�rjestus on Age ja siis Name
select top 3 Age, Name from Person

-- 3tund 12.03.2025

--n�ita esimesed 50% tabelis
select top 50 percent * from Person

--j�rjestab vanuse j�rgi isikud
-- see p�ring ei j�rjesta numbreid �igesti kuna Age on nvarchar
select * from Person order by Age desc

--castime Age int andmet��biks ja siis j�rjestab �igesti
select * from Person order by CAST(Age as int)

-- k�ikide isikute koondvanus
select sum(cast(Age as int)) as [Total Age] from Person

--k]ige noorem isik
select min(cast(Age as int)) from Person
--k]ige vanem isik
select max(cast(Age as int)) from Person

-- n'eme konkreetsetes linnades olevate isikute koondvanust
-- enne oli Age nvarchar, aga enne p�ringut muudame selle int-ks
select City, sum(Age) as TotalAge from Person group by City

-- n��d muudame muutuja andmet��pi koodiga
alter table Person
alter column Name nvarchar(25)

--- kuvab esimeses reas v�lja toodud j�rjestuses ja kuvab Age-i TotalAge-ks
--- j�rjestab City-s olevate nimede j�rgi ja siis GenderId j�rgi
select City, GenderId, sum(Age) as TotalAge from Person
group by City, GenderId order by City

--- n�itab, et mitu rida on selles tabelis
select count(*) from Person
select * from Person

--- n�itab tulemust, et mitu inimest on GenderId v��rtusega 2 konkreetses linnas
-- veel arvutab vanuse kokku
select City, GenderId, sum(Age) as TotalAge, count(Id)as [Total Person(s)]
from Person
where GenderId = '2'
group by GenderId, City

insert into Person values
(10, 'Black Panther', 'b@b.com', 2, 34, 'New York')

--- n�itab �ra inimeste koondvanuse, kelle vanus on v�hemalt 29 a
-- kui palju neid igas linnas elab
select GenderId, City, sum(Age) as TotalAge, count(Id)
as [Total Person(s)]
from Person
group by GenderId, City having sum(Age) > 29


--loome tabelid Employees ja Department
create table Department
(
Id int primary key,
DepartmentName nvarchar(50),
Location nvarchar(50),
DepartmentHead nvarchar(50)
)

create table Employees
(
Id int primary key,
Name nvarchar(50),
Gender nvarchar(50),
Salary nvarchar(50),
DepartmentId int
)
select * from Employees


insert into Employees (Id, Name, Gender, Salary, DepartmentId)
values (1, 'Tom', 'Male', 4000, 1)
insert into Employees (Id, Name, Gender, Salary, DepartmentId)
values (2, 'Pam', 'Female', 3000, 3)
insert into Employees (Id, Name, Gender, Salary, DepartmentId)
values (3, 'John', 'Male', 3500, 1)
insert into Employees (Id, Name, Gender, Salary, DepartmentId)
values (4, 'Sam', 'Male', 4500, 2)
insert into Employees (Id, Name, Gender, Salary, DepartmentId)
values (5, 'Todd', 'Male', 2800, 2)
insert into Employees (Id, Name, Gender, Salary, DepartmentId)
values (6, 'Ben', 'Male', 7000, 1)
insert into Employees (Id, Name, Gender, Salary, DepartmentId)
values (7, 'Sara', 'Female', 4800, 3)
insert into Employees (Id, Name, Gender, Salary, DepartmentId)
values (8, 'Valarie', 'Female', 5500, 1)
insert into Employees (Id, Name, Gender, Salary, DepartmentId)
values (9, 'James', 'Male', 6500, NULL)
insert into Employees (Id, Name, Gender, Salary, DepartmentId)
values (10, 'Russell', 'Male', 8800, NULL)

insert into Department(Id, DepartmentName, Location, DepartmentHead)
values 
(1, 'IT', 'London', 'Rick'),
(2, 'Payroll', 'Delhi', 'Ron'),
(3, 'HR', 'New York', 'Christie'),
(4, 'Other Department', 'Sydney', 'Cindrella')

select * from Department
select * from Employees

--left join
select Name, Gender, Salary, DepartmentName
from Employees
left join Department
on Employees.DepartmentId = Department.Id

-- arvutab k]ikide palgad kokku
select sum(cast(Salary as int)) from Employees
-- k]ige v'iksema palgasaaja palk
select min(cast(Salary as int)) from Employees
--�he kuu palgafond linnade l�ikes
select Location, sum(cast(Salary as int)) as TotalSalary
from Employees
left join Department
on Employees.DepartmentId = Department.Id
group by Location

alter table Employees
add City nvarchar(30)

--sooline erip'ra palkade osas
select City, Gender, sum(cast(Salary as int)) as TotalSalary 
from Employees
group by City, Gender
-- sama nagu eelmine, aga linnad on t'hestikulises j'rjekorras
select City, Gender, sum(cast(Salary as int)) as TotalSalary 
from Employees
group by City, Gender
order by City

-- loeb �ra, mitu rida andmeid on tabelis,
-- * asemele v�ib panna ka muid veergude nimetusi
select count(DepartmentId) from Employees

--mitu t��tajat on soo ja linna kaupa selles tabelis
select Gender, City,
count (Id) as [Total Employee(s)]
from Employees
group by Gender, City

-- n�itab k�ik mehed linnade kaupa
select Gender, City,
count (Id) as [Total Employee(s)]
from Employees
where Gender = 'Male'
group by Gender, City

-- n�itab k�ik naised linnade kaupa
select Gender, City,
count (Id) as [Total Employee(s)]
from Employees
group by Gender, City
having Gender = 'Female'

-- kelle palk on v�hemalt �le 4000
select * from Employees where sum(cast(Salary as int)) > 4000
-- n��d �ige p�ring
select * from Employees where Salary > 4000

-- k]igil,kellel on palk �le 4000 ja arvutab need kokku ning n�itab soo kaupa
select Gender, City, sum(cast(Salary as int)) as TotalSalary, count (Id) as [Total Employee(s)]
from Employees group by Gender, City
having sum(cast(Salary as int)) > 4000

--loome tabeli, milles hakatakse automaatselt nummerdama Id-d
create table Test1
(
Id int identity(1,1),
Value nvarchar(20)
)
insert into Test1 values('X')
select * from Test1

--kustutage �ra City veerg Employees tabelist
alter table Employees
drop column City

--- inner join
-- kuvab neid, kellel on DepartmentName all olemas v��rtus
select Name, Gender, Salary, DepartmentName
from Employees
inner join Department
on Employees.DepartmentId = Department.Id

-- left join
-- kuidas saada k]ik andmed Employees tabelist k�tte
select Name, Gender, Salary, DepartmentName
from Employees
left join Department -- v�ib kasutada ka LEFT OUTER JOIN-i
on Employees.DepartmentId = Department.Id

-- right join
-- kuidas saada Deparmtentname alla uus nimetus e antud juhul Other Department
select Name, Gender, Salary, DepartmentName
from Employees
right join Department
on Employees.DepartmentId = Department.Id

-- full outer join
--- kuidas saada k�ikide tabelite v��rtused �hte p�ringusse
select Name, Gender, Salary, DepartmentName
from Employees
full outer join Department
on Employees.DepartmentId = Department.Id

--- cross join v�tab kaks allpool olevat tabelit kokku ja korrutab need omavahel l�bi
select Name, Gender, Salary, DepartmentName
from Employees
cross join Department

--p�ringu sisu e loogika
select ColumnList
from LeftTable
joinType RightTable
on JoinCondition

--- kuidas kuvada ainult need isikud, kellel on DepartmentName NULL
select Name, Gender, Salary, DepartmentName
from Employees
left join Department
on Employees.DepartmentId = Department.Id
where Employees.DepartmentId is null

-- 4 tund 19.03.2025
--teine variant
select Name, Gender, Salary, DepartmentName
from Employees
left join Department
on Employees.DepartmentId = Department.Id
where Department.Id is null

-- kuidas saame Department tabelis oleva rea, kus on NULL
select Name, Gender, Salary, DepartmentName
from Employees
right join Department
on Employees.DepartmentId = Department.Id
where Employees.DepartmentId is null

-- full join
-- m�lema tabeli mitte-kattuvate v��rtustega read kuvab v�lja
select Name, Gender, Salary, DepartmentName
from Employees
full join Department
on Employees.DepartmentId = Department.Id
where Employees.DepartmentId is null
or Department.Id is null

-- saame muuta tabeli nimetust, alguses vana tabeli nimi ja siis uus soovitud
sp_rename 'Department123' , 'Department'

--teeme left join-i, aga Employees tabeli nimetus on l�hendina: E
select E.Name as Employee, M.Name as Manager
from Employees E
left join Employees M
on E.ManagerId = M.Id

alter table Employees
add ManagerId int

--inner join
--kuvab ainult ManagerId all olevate isikute v��rtuseid
select E.Name as Employee, M.Name as Manager
from Employees E
inner join Employees M
on E.ManagerId = M.Id

--cross join
--k�ik saavad k�ikide �lemused olla
select E.Name as Employee, M.Name as Manager
from Employees E
cross join Employees M

select isnull('Asd', 'No manager') as Manager

--NULL asemel kuvab No Manager
select coalesce(NULL, 'No Manager') as Manager

--- neil kellel ei ole �lemust, siis paneb neile No Manager teksti
select E.Name as Employee, isnull(M.Name, 'No Manager') as Manager
from Employees E
left join Employees M
on E.ManagerId = M.Id

--teeme p'ringu, kus kasutame case-i
select E.Name as Employee, case when M.Name is null then 'No Manager'
else M.Name end as Manager
from Employees E
left join Employees M
on E.ManagerId = M.Id

--lisame tabelisse uued veerud
alter table Employees
add MiddleName nvarchar(30)
alter table Employees
add LastName nvarchar(30)

---muudame veeru nime
sp_rename 'Employees.Name', 'FirstName'

update Employees
set FirstName = 'Tom', MiddleName = 'Nick', LastName = 'Jones'
where Id = 1

update Employees
set FirstName = 'Pam', MiddleName = NULL, LastName = 'Anderson'
where Id = 2

update Employees
set FirstName = 'John', MiddleName = NULL, LastName = NULL
where Id = 3

update Employees
set FirstName = 'Sam', MiddleName = NULL, LastName = 'Smith'
where Id = 4

update Employees
set FirstName = NULL, MiddleName = 'Todd', LastName = 'Someone'
where Id = 5

update Employees
set FirstName = 'Ben', MiddleName = 'Ten', LastName = 'Sven'
where Id = 6

update Employees
set FirstName = 'Sara', MiddleName = NULL, LastName = 'Connor'
where Id = 7

update Employees
set FirstName = 'Valarie', MiddleName = 'Balerine', LastName = NULL
where Id = 8

update Employees
set FirstName = 'James', MiddleName = '007', LastName = 'Bond'
where Id = 9

update Employees
set FirstName = NULL, MiddleName = NULL, LastName = 'Crowe'
where Id = 10

select * from Employees

--igast reast v�tab esimesena t�idetud lahtri ja kuvab ainult seda
select Id, coalesce(FirstName, MiddleName, LastName) as Name
from Employees

--loome kaks tabelit juurde
create table IndianCustomers
(
Id int identity(1,1),
Name nvarchar(25),
Email nvarchar(25)
)

create table UKCustomers
(
Id int identity(1,1),
Name nvarchar(25),
Email nvarchar(25)
)

--sisestame tabelisse andmeid
insert into IndianCustomers (Name, Email)
values ('Raj', 'R@R.com'),
('Sam', 'S@S.com')

insert into UKCustomers (Name, Email)
values ('Ben', 'B@B.com'),
('Sam', 'S@S.com')

select * from IndianCustomers
select * from UKCustomers

--kasutame union all, n�itab k�iki ridu
select Id, Name, Email from IndianCustomers
union all
select Id, Name, Email from UkCustomers

--korduvate v��rtustega read pannakse �hte ja ei korrata
select Id, Name, Email from IndianCustomers
union
select Id, Name, Email from UKCustomers

--kasuta union all ja sorteeri nime j�rgi
select Id, Name, Email from IndianCustomers
union all
select Id, Name, Email from UkCustomers
order by Name

--- stored procedure
create procedure spGetEmployees
as begin
	select FirstName, Gender from Employees
end

-- kutsuda stored procedure esile
spGetEmployees
exec spGetEmployees
execute spGetEmployees

create proc spGetEmployeesByGenderAndDepartment
@Gender nvarchar(20),
@DepartmentId int
as begin
	select FirstName, Gender, DepartmentId from Employees where Gender = @Gender
	and DepartmentId = @DepartmentId
end

-- kutsume selle sp esile ja selle puhul tuleb sisestada parameetrid
spGetEmployeesByGenderAndDepartment 'Male', 1

--niimoodi saab sp tahetud j�rjekorrast m��da minna, kui ise paned muutujad paika
spGetEmployeesByGenderAndDepartment @DepartmentId = 1, @Gender = 'Male'

--saab sp sisu vaadata result vaates
sp_helptext spGetEmployeesByGenderAndDepartment

-- kuidas muuta sp-d ja v�ti peale panna, et keegi teine peale teie ei saaks muuta
alter proc spGetEmployeesByGenderAndDepartment
@Gender nvarchar(20),
@DepartmentId int
with encryption --paneb v�tme peale
as begin 
	select FirstName, Gender, DepartmentId from Employees where Gender = @Gender
	and DepartmentId = @DepartmentId
end

sp_helptext spGetEmployeesByGenderAndDepartment

-- sp tegemine
create proc spGetEmployeeCountByGender
@Gender nvarchar(20),
@EmployeeCount int output
as begin
	select @EmployeeCount = count(Id) from Employees where Gender = @Gender
end

--annab tulemuse, kus loendab 'ra n]uetele vastavad read
--prindib ka tulemuse kirja teel
declare @TotalCount int
execute spGetEmployeeCountByGender 'Female', @TotalCount out
if(@TotalCount = 0)
	print '@TotalCount is null'
else
	print '@Total is not null'
print @TotalCount


--- n�itab �ra, et mitu rida vastab n�uetele
declare @TotalCount int
execute spGetEmployeeCountByGender @EmployeeCount = @totalCount out, @Gender = 'Male'
print @TotalCount

--sp sisu vaatamine
sp_help spGetEmployeeCountByGender
-- tabeli info
sp_help Employees
-- kui soovid sp teksti n�ha
sp_helptext spGetEmployeeCountByGender

--millest s�ltub seesp
sp_depends spGetEmployeeCountByGender
-- vaatame tabeli s�ltuvust
sp_depends Employees

-- 
create proc spGetNameById
@Id int,
@Name nvarchar(20) output
as begin
	select @Id = Id, @Name = FirstName from Employees
end
--veateadet ei n�ita, aga tulemust ka ei ole
spGetNameById 1, 'Tom'

--t��tav variant
declare @FirstName nvarchar(20)
execute spGetNameById 1, @FirstName output
print 'Name of the employee = ' + @FirstName

-- uus sp
create proc spGetNameById1
@Id int,
@Name nvarchar(20) output
as begin
	select @Id = Id, @Name = FirstName from Employees where Id = @Id
end

declare @FirstName nvarchar(20)
execute spGetNameById1 1, @FirstName output
print 'Name of the employee = ' + @FirstName

--- 5 tund 26.03.2025

declare 
@FirstName nvarchar(20)
execute spGetNameById1 1, @FirstName out
print 'Name = ' + @FirstName

create proc spGetnameById2
@Id int 
as begin
	return (select FirstName from Employees where Id = @Id)
end

-- tuleb veateade kuna kutsusime v'lja int-i, aga Tom on string
declare @EmployeeName nvarchar(50)
execute @EmployeeName = spGetNameById2 1
print 'Name of the employee = ' + @EmployeeName

-- sisseehitatud string funktsioonid
-- see konverteerib ASCII t�he v��rtuse numbriks
select ASCII('a')
-- kuvab A-t�he
select char(65)

---prindime kogu t�hestiku v�lja
declare @Start int
set @Start = 97
while (@Start <= 122)
begin 
	select char (@Start)
	set @Start = @Start + 1
end

---eemaldame t�hjad kohad sulgudes vasakult poolt
select ltrim('             Hello')

select * from Employees

--t�hikute eemaldamine veerust
select LTRIM(FirstName) as [First Name], MiddleName, LastName from Employees

---paremalt poolt eemaldab t�hjad stringid
select rtrim('    Hello     --      ')

-- 6 tund 02.04.2025

--keerab kooloni sees olevad andmed vastupidiseks
--vastavalt upper ja lower-ga saan muuta m�rkide suurust
--reverse funktsioon p��rab k�ik �mber
select REVERSE(upper(ltrim(FirstName))) as [First Name], MiddleName, lower(LastName) as LastName,
RTRIM(LTRIM(FirstName)) + ' ' + MiddleName + ' ' + LastName as FullName
from Employees

--n�itab, et mitu t�hte on s�nal ja loeb t�hikud sisse
select FirstName, len(FirstName) as [Total Characters] from Employees
--eemaldame t[hikud ja ei loe sisse ????
select FirstName, len(ltrim(FirstName)) as [Total Characters] from Employees
select * from Employees

--left, right ja substring
--vasakult poolt neli esimest t�hte
select LEFT('ABCDEF', 4)
--paremalt poolt kolm t�hte
select RIGHT('ABCDEF', 3)

--kuvab @-t�hem�rgi asetust
select CHARINDEX('@', 'sara@aaa.com')

--esimene nr peale komakohta n�itab, et mitmendast alustab 
--ja siis mitu nr peale seda kuvada
select SUBSTRING('pam@bbb.com', 4, 4)

--- @-m�rgist kuvab kom t�hem�rki. Viimase nr saab m��rata pikkust
select substring('pam@bbb.com', CHARINDEX('@', 'pam@bbb.com') + 1, 2)

--peale @-m�rki reguleerib t�hem�rkide pikkuse n�itamist
select substring('pam@bbb.com', CHARINDEX('@', 'pam@bbb.com') + 1, 
len('pam@bbb.com') - charindex('@', 'pam@bbb.com')) 


alter table Employees
add Email nvarchar(20)

select * from Employees

update Employees set Email = 'Tom@aaa.com' where Id = 1
update Employees set Email = 'Pam@bbb.com' where Id = 2
update Employees set Email = 'John@aaa.com' where Id = 3
update Employees set Email = 'Sam@bbb.com' where Id = 4
update Employees set Email = 'Todd@bbb.com' where Id = 5
update Employees set Email = 'Ben@ccc.com' where Id = 6
update Employees set Email = 'Sara@ccc.com' where Id = 7
update Employees set Email = 'Valarie@aaa.com' where Id = 8
update Employees set Email = 'James@bbb.com' where Id = 9
update Employees set Email = 'Russel@bbb.com' where Id = 10

---tahame teada saada domeeninimed emailides
select SUBSTRING(Email, CHARINDEX('@', Email) + 1,
len(Email) - charindex('@', Email)) as EmailDomain
from Employees

--lisame *-m�rgi alates teatud kohast
select FirstName, LastName,
	SUBSTRING(Email, 1, 2) + REPLICATE('*', 5) + --peale teist t�hem�rki paneb viis t�rni
	SUBSTRING(Email, CHARINDEX('@', Email), len(Email) - CHARINDEX('@', Email)+1) as Email --kuni @-m�rgini on d�naamiline
from Employees

---kolm korda n�itab stringis olevat v��rtust
select REPLICATE('asd', 3)

-- kuidas sisestada t�hikut kahe nime vahele
select space(5)

--t�hikute arv kahe nime vahel
select FirstName + space(20) + LastName as FullName
from Employees

--PATINDEX
--sama, mis charindex, aga d�naamilisem ja saab kasutada wildcardi
select Email, PATINDEX('%@aaa.com', Email) as FirstOccurence
from Employees
where PATINDEX('%@aaa.com', Email) > 0 ---leian k�ik selle domeeni esindajad ja
-- alates mitmendast m�rgist algab @

--- k�ik .com-d asendatakse .net-ga
select Email, REPLACE(Email, '.com', '.net') as ConvertedEmail
from Employees

--soovin asendada peale esimest m�rki kolm t�hte viie t�rniga
--peate kasutama stuff-i
select FirstName, LastName, Email,
	stuff(Email, 2, 3, '*****') as StuffedEmail
from Employees

---- aja�hikute tabel
create table DateTime
(
c_time time,
c_date date,
c_smalldatetime smalldatetime,
c_datetime datetime,
c_datetime2 datetime2,
c_datetimeoffset datetimeoffset
)

select * from DateTime

---konkreetse masina kellaaeg
select GETDATE(), 'GETDATE()'

insert into DateTime
values (getdate(), getdate(), getdate(), getdate(), getdate(), getdate())

--muudame tabeli andmeid
update DateTime set c_datetimeoffset = '2025-04-02 14:06:17.0566667 +10:00'
where c_datetimeoffset = '2025-04-02 14:06:17.0566667 +00:00'

select CURRENT_TIMESTAMP, 'CURRENT TIMESTAMP' -- aja p�ring
-- leida veel kolm aja p�ringut
select SYSDATETIME(), 'SYSDATETIME' --natuke t�psem aja p�ring
select SYSDATETIMEOFFSET(), 'SYSDATETIMEOFFSET' --t�pne aeg koos ajalise nihkega UTC suhtes
select GETUTCDATE(), 'GETUTCDATE' --utc aeg

---
select isdate('asd') --tagastab 0 kuna string ei ole date
select isdate(GETDATE()) --tagastab 1 kuna on aeg
select isdate('2025-04-02 14:06:17.0566667') --tagastab 0 kuna max 3 numbrit peale koma tohib olla
select isdate('2025-04-02 14:06:17.056') --tagastab 1
select day(getdate()) -- annab t�nase p�eva nr
select day('01/31/2025')-- annab stringis oleva kp ja j�rjestus peab olema �ige
select month(getdate()) -- annab jooksva kuu arvu
select month('01/31/2025') --annab stringis oleva kuu nr
select year(getdate()) -- annab jooksva aasta arvu
select year('01/31/2025') --annab stringis oleva aasta nr

create table EmployeesWithDates
(
	Id nvarchar(2),
	Name nvarchar(20),
	DateOfBirth datetime
)

INSERT INTO EmployeesWithDates  (Id, Name, DateOfBirth)  
VALUES (1, 'Sam', '1980-12-30 00:00:00.000');
INSERT INTO EmployeesWithDates  (Id, Name, DateOfBirth)  
VALUES (2, 'Pam', '1982-09-01 12:02:36.260');
INSERT INTO EmployeesWithDates  (Id, Name, DateOfBirth)  
VALUES (3, 'John', '1985-08-22 12:03:30.370');
INSERT INTO EmployeesWithDates  (Id, Name, DateOfBirth)  
VALUES (4, 'Sara', '1979-11-29 12:59:30.670');

--- kuidas v]tta [hest veerust andmeid ja selle abil luua uued veerud
select Name, DateOfBirth, DATENAME(WEEKDAY, DateOfBirth) as [Day], --vt DoB veerust p'eva ja kuvab p'eva nimetuse s]nana
	MONTH(DateOfBirth) as MonthNumber,  -- vt DoB veerust kp-d ja kuvab kuu nr
	DATENAME(Month, DateOfBirth) as [MonthName], -- vt DoB veerust kp-d ja kuvab kuu s�nana
	Year(DateOfBirth) as [Year] -- v�tab DoB veerust aasta
from EmployeesWithDates

-- tund 7 09.04.25
select DATEPART(WEEKDAY, '2025-01-29 12:59:30.670') --n�itab nelja kuna USA n�dal algab p�hap�evast
select DATEPART(month, '2025-01-29 12:59:30.670') --n�itab kuu numbrit
select dateadd(day, 20, '2025-01-29 12:59:30.670') --liidab stringis olevale kp-le 20 p�eva juurde
select dateadd(day, -20, '2025-01-29 12:59:30.670') --lahutab 20 p�eva maha
select datediff(month, '11/30/2024', '01/30/2024') --kuvab kahe stringi vahel olevat kuudevahelist aega
select datediff(year, '11/30/2020', '01/30/2025') --kuvab kahe stringi vahel olevat aastatevahelist aega

create function fnComputeAge(@DOB datetime)
returns nvarchar(50)
as begin
	declare @tempdate datetime, @years int, @months int, @days int
		select @tempdate = @DOB

		select @years = datediff(year, @tempdate, getdate()) - case when (month(@DOB) > month(getdate())) or (month(@DOB)
		= MONTH(getdate()) and day(@DOB) > day(getdate())) then 1 else 0 end
		select @tempdate = DATEADD(year, @years, @tempdate)

		select @months = datediff(MONTH, @tempdate, getdate()) - case when day(@DOB) > day(getdate()) then 1 else 0 end
		select @tempdate = DATEADD(Month, @months, @tempdate)

		select @days = datediff(day, @tempdate, getdate())

	declare @Age nvarchar(50)
		set @Age = cast(@years as nvarchar(4)) + ' Years ' + cast(@months as nvarchar(2)) + ' Months ' + CAST(@days as nvarchar(2)) + 
		' Days old'
	return @Age
end

--saame vaadata kasutajate vanust
select Id, Name, DateOfBirth, dbo.fnComputeAge(DateOfBirth) as Age 
from EmployeesWithDates

-- kui kasutame seda funktsiooni, 
-- siis saame teada t'nase p�eva vahet stringis v�lja tooduga
select dbo.fnComputeAge('11/30/2010')

--nr peale DOB muutujat n'itab, et mismoodi kuvada DOB-d
select Id, Name, DateOfBirth,
convert(nvarchar, DateOfBirth, 126) as ConvertedDOB
from EmployeesWithDates

select Id, Name, Name + ' - ' + cast(Id as nvarchar) as [Name-Id]
from EmployeesWithDates

select cast(getdate() as date) --t�nane kp
select convert(date, getdate())  --t�nane kp

---matemaatilised funktsioonid
select ABS(-101.5) --abs on absoluutv��rtus ja miinus v�etakse �ra
select CEILING(15.2) --�mardab suurema arvu poole
select CEILING(-15.2) --tulemus on -15 ja suurendab positiivse t�isarvu suunas
select floor(15.2) --�mardab v�iksema numbri poole
select floor(-15.2)--�mardab v�iksema numbri poole e -16
select POWER(2, 4) --hakkab korrutama 2x2x2x2, esimene nr on korrutatav
select SQUARE(9) --antud juhul 9 ruudus
select sqrt(81) --annab vastuse 9, ruutjuur

select rand() --annab suvalise nr
select floor(rand() * 100) --korrutab sajaga iga suvalise nr

--iga kord n�itab 10 suvalist nr-t
declare @counter int
set @counter = 1
while (@counter <= 10)
	begin
		print floor(rand() * 1000)
		set @counter = @counter + 1
	end

select round(850.556, 2) --�mardab kaks kohta peale komat, tulemus 850.560
select round(850.556, 2, 1) --�mardab allpoole, tulemus 850.550
select round(850.556, 1) --�mardab �lespoole ja v�tab ainult esimese nr peale koma 850.600
select round(850.556, 1, 1) --�mardab allapoole
select round(850.556, -2) --�mardab t�isnr �lesse
select round(850.556, -1) --�mardab t�isnr allapoole

---
create function dbo.CalculateAge(@DOB date)
returns int
as begin
declare @Age int

set @Age = DATEDIFF(YEAR, @DOB, GETDATE()) -
	case
		when (MONTH(@DOB) > MONTH(getdate())) or
			 (MONTH(@DOB) > MONTH(GeTDatE()) and day(@DOB) > day(getdate()))
			 then 1
			 else 0
			 end
		return @Age
end

exec CalculateAge '08/14/2010'

--arvutab v�lja, kui vana on isik ja v�tab arvesse kuud ja p�evad
--antud juhul n�itab k�ike, kes on �le 36 a vanad
select Id, Name, dbo.CalculateAge(DateOfBirth) as Age from EmployeesWithDates
where dbo.CalculateAge(DateOfBirth) > 42

---inline table valued functions
alter table EmployeesWithDates
add DepartmentId int
alter table EmployeesWithDates
add Gender nvarchar(10)

select * from EmployeesWithDates

-- scalare function annab mingis vahemikus olevaid andmeid, aga 
-- inline table values ei kasuta begin ja ned funktsioone
-- scalar annab v��rtused ja inline annab tabeli

create function fn_EmployeesByGender(@Gender nvarchar(10))
returns table
as
return (select Id, Name, DateOfBirth, DepartmentId, Gender
		from EmployeesWithDates
		where Gender = @Gender)

-- k�ik female t��tajad
select * from fn_EmployeesByGender('female')

select * from fn_EmployeesByGender('female')
where Name = 'Pam'

select * from Department


select Name, Gender, DepartmentName
from fn_EmployeesByGender('male') E
join Department D on D.Id = E.DepartmentId

-- inline funktsioon
create function fn_GetEmployees()
returns table as
return (select Id, Name, cast(DateOfBirth as date)
		as DOB
		from EmployeesWithDates)

select * from fn_GetEmployees()

-- teha multi-state funktsioon
-- peab defineerima uue tabeli veerud koos muutujatega
-- Id int, Name nvarchar(20), DOB date
-- funktsiooni nimi on fn_MS_getEmployees()
create function fn_MS_GetEmployees()
returns @Table Table (Id int, Name nvarchar(20), DOB date)
as begin
	insert into @Table
	select Id, Name, cast(DateOfBirth as date) from EmployeesWithDates

	return
end

select * from fn_MS_GetEmployees()

--- inline tabeli funktsioonid on paremini t��tamas kuna k�sitletakse vaatena
--- multi puhul on pm tegemist stored proceduriga ja kulutab ressurssi rohkem

update fn_GetEmployees() set Name = 'Sam1' where Id = 1 -- saab muuta andmeid
update fn_MS_GetEmployees() set Name = 'Sam 1' where Id = 1 --ei saa muuta andmeid multistate puhul

-- deterministic ja non-deterministic
select count(*) from EmployeesWithDates
select SQUARE(3) -- k�ik tehtem�rgid on deterministic funktdsioonid,
--sinna kuuluvad veel sum, avg ja square

-- non-deterministic 
select getdate()
select CURRENT_TIMESTAMP
select rand() --see funktsioon saab olla m�lemas kategoorias, k�ik oleneb sellest
-- kas sulgudes on 1 v�i ei ole midagi

--loome funktsiooni
alter function fn_GetNameById(@id int)
returns nvarchar(30)
with encryption
as begin
	return (select Name from EmployeesWithDates where Id = @id)
end

select dbo.fn_GetNameById(1)

alter function fn_getEmployeeNameById(@Id int)
returns nvarchar(20)
with encryption
as begin
	return (select Name from EmployeesWithDates where Id = @Id)
end

sp_helptext fn_GetNameById

--muudame �levalpool olevat funktsiooni. 
--Kindlasti tabeli ette panna dbo.TabeliNimi
alter function dbo.fn_getEmployeeNameById(@Id int)
returns nvarchar(20)
with schemabinding
as begin
	return (select Name from dbo.EmployeesWithDates where Id = @Id)
end

--ei saa kustutada tabeleid ilma funktsiooni kustutamata
drop table dbo.EmployeesWithDates

--- temporary tables

--- #-m�rgi ette panemisel saame aru, et tegemist on temp tabeliga
--- seda tabelit saab ainult selles p�ringus avada
create table #PersonDetails(Id int, Name nvarchar(20))

insert into #PersonDetails values(1, 'Mike')
insert into #PersonDetails values(2, 'John')
insert into #PersonDetails values(3, 'Todd')

select * from #PersonDetails

select Name from sysobjects
where Name like '#PersonDetails%'

--- kustuta temp table
drop table #PersonDetails

create proc spCreateLocalTempTable
as begin
create table #PersonDetails(Id int, Name nvarchar(20))

insert into #PersonDetails values(1, 'Mike')
insert into #PersonDetails values(2, 'John')
insert into #PersonDetails values(3, 'Todd')

select * from #PersonDetails
end

exec spCreateLocalTempTable

--globaalse temp tabeli tegemine
create table ##PersonDetails(Id int, Name nvarchar(20))

--Erinevused lokaalse ja globaalse ajutise tabeli osas:
--1. Lokaalsed ajutised tabelid on �he # m�rgiga, 
--aga globaalsel on kaks t�kki.
--2. SQL server lisab suvalisi numbreid lokaalse ajutise tabeli nimesse, 
--aga globaalse puhul seda ei ole.
--3. Lokaalsed on n�htavad ainult selles sessioonis, 
--mis on selle loonud, aga globaalsed on n�htavad k�ikides sessioonides.
--4. Lokaalsed ajutised tabelid on automaatselt kustutatud, 
--kui selle loonud sessioon on kinni pandud, 
--aga globaalsed ajutised tabelid l�petatakse alles 
--peale viimase �henduse l�petamist.

-- rida 1147
-- tund

create table EmployeeWithSalary
(
Id int primary key,
Name nvarchar(35),
Salary int,
Gender nvarchar(10)
)

INSERT INTO EmployeeWithSalary (Id, Name, Salary, Gender)  
VALUES (1, 'Sam', '2500', 'Male')
INSERT INTO EmployeeWithSalary (Id, Name, Salary, Gender)  
VALUES (2, 'Pam', '6500', 'Female')
INSERT INTO EmployeeWithSalary (Id, Name, Salary, Gender)  
VALUES (3, 'John', '4500', 'Male')
INSERT INTO EmployeeWithSalary (Id, Name, Salary, Gender)  
VALUES (4, 'Sara', '5500', 'Female')
INSERT INTO EmployeeWithSalary (Id, Name, Salary, Gender)  
VALUES (5, 'Todd', '3100', 'Male')


--index
create table EmployeeWithSalary
(
Id int primary key,
Name nvarchar(35),
Salary int,
Gender nvarchar(10)
)

insert into EmployeeWithSalary values(1, 'Sam', 2500, 'Male')
insert into EmployeeWithSalary values(2, 'Pam', 6500, 'Female')
insert into EmployeeWithSalary values(3, 'John', 4500, 'Male')
insert into EmployeeWithSalary values(4, 'Sara', 5500, 'Female')
insert into EmployeeWithSalary values(5, 'Todd', 3100, 'Male')


--Miks indeksid?
--Indekseid kasutatakse päringute tegemisel, mis annavad meile kiiresti andmeid. 
--Indekseid luuakse tabelites ja vaadetes. Indeks tabelis või vaates on samasugune raamatu indeksile.

--Kui raamatus ei oleks indeksit ja tahaksin üles leida konkreetse peatüki, 
--siis sa peaksid kogu raamatu läbi vaatama. 

--Kui indeks on olemas, siis vaatad peatüki leheküljenumbrit ja 
--liigud vastavale leheküljele.

--Raamatuindeks aitab oluliselt kiiremini üles leida vajaliku peatüki. 
--Sama teevad ka tabeli ja vaate indeksid serveris.

--Õigete indeksite eksisteerimine lühendab oluliselt päringu tulemust. 
--Kui indeksit ei ole, siis päring teeb kogu tabeli ülevaatuse 
--ja seda kutsutakse Table Scan-ks ja see on halb jõudlusele.

select * from EmployeeWithSalary
where Salary > 5000 and Salary < 7000

---loome indeksi, mis asetab palga kahanevasse järjestusse
create index IX_Employee_Salary
on EmployeeWithSalary (Salary asc)

select * from EmployeeWithSalary

--- indeksi kustutamine: IX_Employee_Salary
select * from EmployeeWithSalary with(index(IX_Employee_Salary))
select Name, Salary from EmployeeWithSalary with(index = IX_Employee_Salary)

-- saame teada, et mis on selle tabeli primaarv]ti ja index
exec sys.sp_helpindex @objname = 'EmployeeWithSalary'

--saame vaadata tabelit koos selle sisuga alates väga detailsest infost
select
	TableName = t.name,
	IndexName = ind.name,
	IndexId = ind.index_id,
	ColumnId = ic.index_column_id,
	ColumnName = col.name,
	ind.*,
	ic.*,
	col.*
from
	sys.indexes ind
inner join
	sys.index_columns ic on ind.object_id = ic.object_id and ind.index_id = ic.index_id
inner join
	sys.columns col on ic.object_id = col.object_id and ic.column_id = col.column_id
inner join
	sys.tables t on ind.object_id = t.object_id
where
	ind.is_primary_key = 0
	and ind.is_unique = 0
	and ind.is_unique_constraint = 0
	and t.is_ms_shipped = 0
order by 
	t.name, ind.name, ind.index_id, ic.is_included_column, ic.key_ordinal;

--indeski kustutamine
drop index EmployeeWithSalary.IX_Employee_Salary

---- indeksi tüübid:
--1. Klastrites olevad
--2. Mitte-klastris olevad
--3. Unikaalsed
--4. Filtreeritud
--5. XML
--6. Täistekst
--7. Ruumiline
--8. Veerusäilitav
--9. Veergude indeksid
--10. Välja arvatud veergudega indeksid

--klastris olev indeks määrab ära tabelis oleva füüsilise järjestuse
--ja selle tulemusel saab tabelis olla ainult üks klastris olev indeks

create table EmployeeCity
(
Id int primary key,
Name nvarchar(50),
Salary int,
Gender nvarchar(10),
City nvarchar(50)
)

exec sp_helpindex EmployeeCity

-- andmete õige järjestuse loovad klastris olevad indeksid ja kasutab selleks nr-t
-- põhjuseks Id kasutamisel tuleneb selle primaarvõtmest
insert into EmployeeCity values(3, 'John', 4500, 'Male', 'New York')
insert into EmployeeCity values(1, 'Sam', 2500, 'Male', 'London')
insert into EmployeeCity values(4, 'Sara', 5500, 'Female', 'Tokyo')
insert into EmployeeCity values(5, 'Todd', 3100, 'Male', 'Toronto')
insert into EmployeeCity values(2, 'Pam', 6500, 'Male', 'Sydney')

-- klastris olevad indeksid dikteerivad säilitatud andmete järjestuse tabelis 
-- ja seda saab klastrite puhul olla ainult üks

select * from EmployeeCity

create clustered index IX_EmployeeCity_Name
on EmployeeCity(Name)

--- annab veateate, et tabelis saab olla ainult üks klastris olev indeks
--- kui soovid, uut indeksit luua, siis kustuta olemasolev

--- saame luua ainult ühe klastris oleva indeksi tabeli peale
--- klastris olev indeks on analoogne telefoni suunakoodile

--loome composite indeksi
--enne tuleb kõik teised klastris olevad indeksid ära kustutada

create clustered index IX_Employee_Gender_Salary
on EmployeeCity(Gender desc, Salary asc)

-- kui teed select päringu sellele tabelile, siis peaksid nägema andmeid, 
-- mis on järjestatud selliselt:
-- Esimeseks võetakse aluseks Gender veerg kahanevas järjestuses 
-- ja siis Salary veerg tõusvas järjestuses

select * from EmployeeCity

--mitte klastris olev indeks
create nonclustered index IX_EmployeeCity_Name
on EmployeeCity(Name)
--teeme päringu tabelile
select * from EmployeeCity

--erinevused kahe indeksi vahel
--1. ainult üks klastris olev indeks saab olla tabeli peale, mitte klastris olevaid indekseid saab olla mitu
--2. klastris olevad indeksid on kiiremad kuna indeks peab tagasi viitama tabelile
--Juhul, kui selekteeritud veerg ei ole olemas indeksis 
--3. Klastris olev indeks määratleb ära tabeli ridade salvestus järjestuse ja ei nõua kettal lisa ruumi.
--Samas mitte klastris olevad indeksid on salvestaud tabelist eraldi ja nõuab lisa ruumi.

create table EmployeeFirstName
(
	Id int primary key,
	FirstName nvarchar(50),
	LastName nvarchar(50),
	Salary int,
	Gender nvarchar(10),
	City nvarchar(50)
)
exec sp_helpindex EmployeeFirstName

insert into EmployeeFirstName values(1, 'Mike', 'Sandoz', 4500, 'Male', 'New York')
insert into EmployeeFirstName values(1, 'John', 'Menco', 2500, 'Male', 'London')

drop index EmployeeFirstName.PK_Employee_3214EC07BBA3B9BA
-- kui käivitad ülevalpool oleva koodi, siis tuleb veateade
-- et SQL server kasutab UNIQUE indeksit jõustamaks väärtuse unikaalsust ja primaar võti
-- koodiga Unikaalseid Indekseid ei saa kustutada, aga käsitsi saab

--sisestame uuesti
insert into EmployeeFirstName values(1, 'Mike', 'Sandoz', 4500, 'Male', 'New York')
insert into EmployeeFirstName values(1, 'John', 'Menco', 2500, 'Male', 'London')

--unikaalset indeksit kasutatakse kindlustamaks väärtuste unikaalsust (sh primaarvõti)

create unique nonclustered index UIX_Employee_FirstName
on EmployeeFirstName(FirstName, LastName)

truncate table EmployeeFirstName --tühjendab tabeli

insert into EmployeeFirstName values(1, 'Mike', 'Sandoz', 4500, 'Male', 'New York')
insert into EmployeeFirstName values(1, 'John', 'Menco', 2500, 'Male', 'London')

--lisame uue unikaalse piirangu
alter table EmployeeFirstName
add constraint UQ_EmployeeFirstName_City
unique nonclustered(City)

--ei luba tabelisse väärtusega uut Londonit
insert into EmployeeFirstName values(3, 'John', 'Menco', 3000, 'Male', 'London')

--saab vaadata indeksite nimekirja
exec sp_helpconstraint EmployeeFirstName

--1. Vaikimisi primaarvõti loob unikaalse klastris oleva indeksi, samas unikaalne piirang loob unikaalse mitte-klastris oleva indeksi
--2. Unikaalset indeksit või piirangut ei saa luua olemasolevasse tabelisse, kui tabel juba sisaldab väärtusi võtmeveerus
--3.Vaikimisi korduvaid väärtuseid ei ole veerus lubatud,
--kui peaks olema unikaalne indeks või piirang. Nt, kui tahad sisestada 10 rida andmeid,
--milles 5 sisaldavad korduvaid andmeid, siis kõik 10 lükatakse tagasi. 
--Kui soovid ainult 5 rida tagasi lükata ja ülejäänud 5 rida sisestada, siis selleks kasutatakse IGNORE_DUP_KEY

create unique index IX_EmployeeFirstName
on EmployeeFirstName(City)
with ignore_dup_key

insert into EmployeeFirstName values(3, 'John', 'Menco', 3512, 'Male', 'London')
insert into EmployeeFirstName values(4, 'John', 'Menco', 3111, 'Male', 'London1')
insert into EmployeeFirstName values(4, 'John', 'Menco', 3222, 'Male', 'London1')

select * from EmployeeFirstName
--enne ignore käsku oleks kõik kolm rida tagasi lükatud, aga nüüd läks keskmine rida läbi kuna linna nimi oli unikaalne

--view 
---view on salvestatud SQL päring. Saab käsitleda ka virtuaalse tabelina
select FirstName, Salary, Gender, DepartmentName
from Employees
join Department
on Employees.DepartmentId = Department.Id

--loome view
create view vEmployeesByDepartment
as
select FirstName, Salary, Gender, DepartmentName
from Employees
join Department
on Employees.DepartmentId = Department.Id

--view päringu esile kutsumine
select * from vEmployeesByDepartment

--view ei salvesta andmeid vaikimisi
--seda tasub võtta, kui salvestatud virtuaalse tabelina

--milleks vaja view-d?:
--saab kasutada andmebaasi skeemi keerukuse lihtsustamiseks,
--mitte IT-inimesele
--piiratud ligipääs andmetele, ei näe kõiki veerge

--teeme view, kus nääb ainult IT-töötajaid
--view nimi on vITEmployeesInDepartment
--kasutame tabeleid Employees ja Department

create view vITEmployeesInDepartment
as
select FirstName, Salary, Gender, DepartmentName
from Employees
join Department
on Employees.DepartmentId = Department.Id
where Department.DepartmentName = 'IT'
--ülevalpool oleva päringut saab liigitada reataseme turvalisuse alla
--tahan näidata ainult IT osakonna töötajaid

select * from vITEmployeesInDepartment

--veeru taseme turvalisus
--peale selecti määratled veergude näitamise ära
alter view vEmployeesInDepartmentSalaryNoShow
as
select FirstName, Salary, Gender, DepartmentName
from Employees
join Department
on Employees.DepartmentId = Department.Id
--Salary veergu ei näita
select * from vEmployeesInDepartmentSalaryNoShow

---saab kasutada esitlemakas koondandmeid ja üksikasjalike andmeid
--view, mis tagastab summeeritud andmeid

create view vEmployeesCountByDepartment
as
select departmentName, count(Employees.Id) as TotalEmployees
from Employees
join Department
on Employees.DepartmentId = Department.Id 
group by DepartmentName

select * from vEmployeesCountByDepartment

--kui soovid vaadata view sisu
sp_helptext vEmployeesCountByDepartment
--muutmine
alter view vEmployeesCountByDepartment
--kustutamine
drop view vEmployeesCountByDepartment
--view uuendused
update vEmployeesCountByDepartment
set [FirstName] = 'Tom' where Id = 2

create view vEmployeesCountByDepartment
as
select Id, FirstName, Gender, DepartmentId
from Employees

--kustutame ja sisestame andmeid
delete from vEmployeesCountByDepartment where Id = 2
insert into vEmployeesCountByDepartment (Id, Gender, DepartmentId, Firstname)
values(2, 'Female', 2, 'Pam'

--indekseeritud view
--MS SQL-s on indekseeritud view nime all ja Oracle-s kutsutakse materjaliseeritud view-ks

create table Product(
  Id int primary key,
  Name nvarchar(20),
  UnitPrice int
)


insert into Product values (1, 'Books', 20)
insert into Product values (2, 'Pens', )
insert into Product values (3, 'Pens', )
insert into Product values (4, 'Pens', )

create table ProductSales
(Id int,
QuantitySold int
)
insert into ProductSales values (1, 10)
insert into ProductSales values (3, 23)
insert into ProductSales values (4, 21)
insert into ProductSales values (2, 12)
insert into ProductSales values (1, 13)
insert into ProductSales values (3, 12)
insert into ProductSales values (4, 13)
insert into ProductSales values (1, 11)
insert into ProductSales values (2, 12),
(1, 14)

--loome view, mis annab meile veerud TotalSales ja TotalTransactions

create view vTotalSalesByProduct
with schemabinding
as
select Name,
sum(isnull((QuantitySold * UnitPrice), 0)) as TotalSales,
COUNT_BIG(*) as TotalTransaction
from dbo.ProductSales
join dbo.Product
on dbo.Product.Id = dbo.ProductSales.Id
group by Name

-- Kui soovida luua ideksi view sisse, siis peab järgima teatud reegleid
-- 1. view tuleb luua koos schemabinding-ga
-- 2. kui lisafunktsioon select list viitab väljendile ja selle tulemuseks 
-- võib olla NULL, siis asendusväärtus peaks olema täpsustatud.
-- Antud juhul kasutasime ISNULL funktsiooni asendamaks NULL väärtust
-- 3. kui GROUPBY on täpsustatud, siis view select list peab sisaldama COUNT_BIG(*) väljendit
-- 4. Baastabelis peaksid view-d olema viidatud kaheosalise nimega e antud juhul dbo.Product ja dbo.ProductSales.

select * from vTotalSalesByProduct
create unique clustered index UIX_vTotalSalesByProduct_Name
on vTotalSalesByProduct(Name)
-- paneb selle view tähestikulisesse järjestusse

create view vEmployeeDetails
@Gender nvarchar(20)
as
select Id, FirstName, Gender, DepartmentId
from Employees
where Gender = @Gender
--vaatesse ei saa kaasa panna parameetreid e antud juhul Gender

create function fnEmployeeDetails (@Gender nvarchar(20))
returns table
as return
(select Id, FirstName, Gender, DepartmentId
from Employees where Gender = @Gender)
--funktsioni esile kutsumine koos parameetriga
select * from fnEmployeeDetails('male')

--order by kasutamine
-- tuleb teha view, mille nimeks on vEmployeeDetailsSorted
-- order by-s tuleb kasutada Id-d
create view vEmployeeDetailsSorted
as
select Id, FirstName, Gender, DepartmentId
from Employees
order by Id
--view puhul ei saa kasutada order by-d

create table ##TestTempTable (Id int, FirstName nvarchar(20), Gender nvarchar(10))

insert into ##TestTempTable values(101, 'Martin', 'Male')
insert into ##TestTempTable values(102, 'Joe', 'Female')
insert into ##TestTempTable values(103, 'Pam', 'Female')
insert into ##TestTempTable values(104, 'James', 'Male')

create view vOnTempTable
as
select Id, FirstName, Gender
from ##TestTempTable
--temp table-s ei saa kasutada view-d

---Triggerid
-- kokku on kolme tüüpi: DML, DDL ja LOGON
-- trigger on stored procedure eriliik, mis automaatselt käivitub kui mingi tegevus peaks andmebaasis aset leidma

-- DML - data manipulation language
-- DML-i põhilised käsklused: insert, update ja delete

-- DML triggereid saab klasifitseerida kahte tüüpi:
-- 1. After trigger (kutsutakse ka FOR triggeriks)
-- 2. Instead of trigger (selmet trigger e selle asemel trigger)

-- after trigger käivitub peale sündmust, kui kuskil on tehtud insert, update ja delete

create table EmployeeAudit
(
Id int identity(1, 1) primary key,
AuditData nvarchar(1000)
)

-- peale iga töötaja sisestamist tahame teada saada töötaja Id-d,
-- päeva ning aega millal sisestati
-- kõik andmed tulevad EmployeeAudit tabelisse

create trigger trEmployeeForInsert
on Employees
for insert
as begin
declare @Id int
select @Id = id from inserted
insert into EmployeeAudit
values ('New employee with Id =' + cast(@Id as nvarchar(5)) + 'is added at '
+ CAST(GETDATE() as nvarchar(20)))
end

select * from Employees
insert into Employees values
(11, 'Bob', 'Blob', 'Bomb', 'Male', 3000, 1, 3, 'bob@bomb.com')

--delete triger
create trigger trEmployeeForDelete
on Employees
for delete
as begin
	declare @Id int
	select @Id = Id from deleted

	insert into EmployeeAudit
	values('An existing employee with Id = ' + cast(@Id as nvarchar(5)) + ' is deleted at ' 
	+ cast(GETDATE() as nvarchar(20)))
end

delete from * Employees where Id = 11

select * from EmployeeAudit

--update trigger
create trigger trEmployeeForUpdate
on Employees
for update
as begin
	--muutujate deklareerimine
	declare @Id int
	declare @OldGender nvarchar(20), @NewGender nvarchar(20)
	declare @OldSalary int, @NewSalary int
	declare @OldDepartmentId int, @NewDepartmentId int
	declare @OldManagerId int, @NewManagerId int
	declare @OldFirstName nvarchar(20), @NewFirstName nvarchar(20)
	declare @OldMiddleName nvarchar(20), @NewMiddleName nvarchar(20)
	declare @OldLastName nvarchar(20), @NewLastName nvarchar(20)
	declare @OldEmail nvarchar(50), @NewEmail nvarchar(50)

	--muutuja kuhu läheb lõpp tekst
	declare @AuditString nvarchar(1000)

	-- laeb kõik uuendatud andmed temp table alla
	select * from #TempTable
	from inserted

	--käib läbi kõik andmed temp table-s
	while(exists(select Id from #TempTable))
	begin
		set @AuditString = ''
		-- selekteerib esimese rea andmed temp table-st
		select top 1 @Id = Id, @NewGender = Gender,
		@NewSalary = Salary, @NewDepartmetnId = DepartmentId,
		@NewManagerId = ManagerId, @NewFirstName = FirstName,
		@NewMiddleName = MiddleName, @NewLastName = LastName,
		@NewEmail = Email
		from #TempTable
		-- võtab vanad andmed kustutatud tabelist
		select @OldGender = Gender,
		@OldSalary = Salary, @OldDepartmetnId = DepartmentId,
		@OldManagerId = ManagerId, @OldFirstName = FirstName,
		@OldMiddleName = MiddleName, @OldLastName = LastName,
		@OldEmail = Email
		from deleted where Id = @Id

		-- loob auditi stringi dünaamiliselt
		set @AuditString = 'Employee with Id = ' + CAST(@Id as nvarchar(4)) + ' changed '
		if(@OldGender <> @NewGender)
			set @AuditString = @AuditString + ' Gender from ' + @OldGender + ' to ' +
			@NewGender

		if(@OldSalary <> @NewSalary)
			set @AuditString = @AuditString + ' Salary from ' + cast(@OldSalary as nvarchar(20)) 
			+ ' to ' + cast(@NewSalary as nvarchar(10))

		if(@OldDepartmetnId <> @NewDepartmetnId)
			set @AuditString = @AuditString + ' DepartmentId from ' + cast(@OldDepartmetnId as nvarchar(20)) 
			+ ' to ' + cast(@NewDepartmetnId as nvarchar(10))

		if(@OldManagerId <> @NewManagerId)
			set @AuditString = @AuditString + ' ManagerId from ' + cast(@OldManagerId as nvarchar(20)) 
			+ ' to ' + cast(@NewManagerId as nvarchar(10))

		if(@OldFirstName <> @NewFirstName)
			set @AuditString = @AuditString + ' Firstname from ' + @OldFirstName + ' to ' +
			@NewFirstName

		if(@OldMiddleName <> @NewMiddleName)
			set @AuditString = @AuditString + ' Middlename from ' + @OldMiddleName + ' to ' +
			@NewMiddleName

		if(@OldLastName <> @NewLastName)
			set @AuditString = @AuditString + ' Lastname from ' + @OldLastName + ' to ' +
			@NewLastName

		if(@OldEmail <> @NewEmail)
			set @AuditString = @AuditString + ' Email from ' + @OldEmail + ' to ' +
			@NewEmail

		insert into dbo.EmployeeAudit values (@AuditString)
		-- kustutab temp table-st rea, et saaksime liikuda uue rea juurde
		delete from #TempTable where Id = @Id
	end
end

update Employees set FirstName = 'test678678', Salary = 4123, MiddleName = '123'
where Id = 10

select * from Employees
select * from EmployeeAudit

--instead of trigger
create table Employee
(
Id int primary key,
Name nvarchar(30),
Gender nvarchar(10),
DepartmentId int
)


insert into Employee values(1, 'John', 'Male', 3)
insert into Employee values(2, 'Mike', 'Male', 2)
insert into Employee values(3, 'Pam', 'Female', 1)
insert into Employee values(4, 'Todd', 'Male', 4)
insert into Employee values(5, 'Sara', 'Female', 1)
insert into Employee values(6, 'Ben', 'Male', 3)

create view vEmployeeDetails
as
select Employee.Id, Name, Gender, DepartmentName
from Employee
join Department
on Employee.DepartmentId = Department.Id

select * from vEmployeeDetails

insert into vEmployeeDetails values(7, 'Valarie', 'Female', 'IT')
--tuleb veateade
--n[[d vaatame, et kuidas saab instead of triggeriga seda probleemi lahendada

create trigger tr_vEmployeeDetails_InsteadOfInsert
on vEmployeeDetails
instead of insert
as begin
	declare @DeptId int
	
	select @DeptId = dbo.Department.Id
	from Department
	join inserted
	on inserted.DepartmentName = Department.DepartmentName

	if(@DeptId is null)
		begin
		raiserror('Invalid department name. Statement terminated', 16, 1)
		return
	end

	insert into dbo.Employee(Id, Name, Gender, DepartmentId)
	select Id, Name, Gender, @DeptId
	from inserted
end

--- raiserror funktsioon
-- selle eesmärk on tuua välja veateade, kui DepartmentName veerus ei ole väärtust
-- ja ei klapi uue sisestatud väärtusega. 
-- Esimene on parameeter on veateate sisu, teine on veataseme nr 
-- (nr 16 tähendab üldiseid vigu),
-- kolmas on olek

delete from Employee where Id = 6

update vEmployeeDetails
set Name = 'Jhonny', DepartmentName = 'IT'
where Id = 1 

--ei saa uuendada andmeid kuna mitu tabelit on mõjutatud

update vEmployeeDetails
set DepartmentName = 'asd'
where Id = 1
select * from Department

create trigger tr_vEmployeeDetails_InsteadOfUpdate
on vEmployeeDetails
instead of update
as begin

	if(update(Id))
	begin
		raiseerror('Id cannot be changed', 16, 1)
		return
	end

	if(update(DepartmentName))
	begin
		declare @DeptId int
		select @DeptId = Department.Id
		from Department
		join inserted
		on inserted.DepartmentName = Department.DepartmentName

		if(@DeptId is null)
		begin
			raiserror('Invalid Department Name', 16, 1)
			return
		end

		update Employee set DepartmentId = @DeptId
		from inserted
		join Employee
		on Employee.Id = inserted.id
	end

	if(update(Gender))
	begin
		update Employee set Gender = inserted.Gender
		from inserted
		join Employee
		on Employee.Id = inserted.id
	end

	if(update(Name))
	begin
		update Employee set Name = inserted.Name
		from inserted
		join Employee
		on Employee.Id = inserted.id
	end
end

update Employee set Name = 'John123', Gender = 'Male', DepartmentId = 3
where Id = 1

select * from vEmployeeDetails

--delete trigger
create view vEmployeeCount
as
select DepartmentId, DepartmentName, count(*) as TotalEmployees
from Employee
join Department
on Employee.DepartmentId = Department.Id
group by DepartmentName, DepartmentId

select * from vEmployeeCount

--tahan näha ainult neid osakondasid, kus kaks ja rohkem töötajaid
--kasutada vEmployeeCount

select DepartmentName, TotalEmployees from vEmployeeCount
where TotalEmployees >=2

select DepartmentName, DepartmentId, count(*) as TotalEmployees
into #TempEmployeeCount
from Employee
join Department
on Employee.DepartmentId = Department.Id
group by DepartmentName, DepartmentId

select * from #TempEmployeeCount

select DepartmentName, TotalEmployees
from #TempEmployeeCount
where TotalEmployees >= 2

select * from sys.triggers

create trigger trEmployeeDetails_InsteadOfDelete
on vEmployeeDetails
instead of delete
as begin
	delete Employee
	from Employee
	join deleted
	on Employee.Id = deleted.Id
end

delete from vEmployeeDetails where Id = 2

--päritud tabelid ja CTE
--CTE tähendab common table expression
select * from Employee

update Employee set Name 'John'
where Id = 1

--CTE
with EmployeeCount(DepartmentName, DepartmentId, TotalEmployees)
as
	(
	select DepartmentName, DepartmentId, count(*) as TotalEmployees
	from Employee
	join Department
	on Employee.DepartmentId = Department.Id
	group by DepartmentName, DepartmentId
	)
select DepartmentName, TotalEmployees
from EmployeeCount
where TotalEmployees >= 2

---CTE-d võivad sarnaneda temp table-ga
-- sarnane päritud tabelile ja ei ole salvestaud objektina
-- ning kestab päringu ulatuses

--päritud tabel
select DepartmentName, TotalEmployees
from
	(
	select DepartmentName, DepartmentId, count(*) as TotalEmployees
	from Employee
	join Department
	on Employee.DepartmentId = Department.Id
	group by DepartmentName, DepartmentId
	)
as EmployeeCount
where TotalEmployees >= 2

--mitu CTE-d järjest
with EmployeeCountBy_Payroll_IT_Dept(DepartmentName, Total)
as
	(
	select DepartmentName, count(Employee.Id) as TotalEmployees
	from Employee
	join Department
	on Employee.DepartmentId = Department.Id
	where DepartmentName in ('Payroll','IT')
	group by DepartmentName
	),
EmployeesCountBy_HR_Admin_Dept(DepartmentName, Total)
as
	(
	select DepartmentName, Count(Employee.Id) as TotalEmployees
	from Employee
	join Department
	on Employee.DepartmentId = Department.Id
	group by DepartmentName
	)
--kui on kaks CTE-d, siis unioni abil ühendada päringud
select * from EmployeeCountBy_Payroll_IT_Dept
union
select * from EmployeesCountBy_HR_Admin_Dept

with EmployeeCount (DepartmentId, TotalEmployees)
as
	(
	select DepartmentId, count(*) as TotalEmployees
	from Employee
	group by DepartmentId
	)
--- select 'Hello'
--- peale CTE-d peab kohe tulema SELECT, INSERT, UPDATE või DELETE 
--- kui proovida midagi muud siis tuleb veateade
select DepartmentName, TotalEmployees
from Department
join EmployeeCount
on Department.Id = EmployeeCount.DepartmentId
order by TotalEmployees

-- uuendamine CTE-s
--loome lihtsa CTE
with Employees_Name_Gender
as
(
	select Id, Name, Gender from Employee
)
select * from Employees_Name_Gender

--uuendame andmeid läbi CTE
with Employees_Name_Gender
as
(
select Id, Name, Gender from Employee
)
update Employees_Name_Gender set Gender = 'Male' where Id = 1

select * from Employee

--kasutame joini CTE tegemisel
with EmployeesByDepartment
as
(
select Employee.Id, Name, Gender, DepartmentName
from Employee
join Department
on Department.Id = Employee.DepartmentId
)
select * from EmployeesByDepartment

--kasutame joini ja muudame ühes tabelis andmeid
with EmployeesByDepartment
as
(
select Employee.Id, Name, Gender, DepartmentName
from Employee
join Department
on Department.Id = Employee.DepartmentId
)
update EmployeesByDepartment set DepartmentName = 'IT' 
where Id = 1

select * from Employee

with EmployeesByDepartment
as
(
select Employee.Id, Name, Gender, DepartmentName
from Employee
join Department
on Department.Id = Employee.DepartmentId
)
update EmployeesByDepartment set Gender = 'Male', DepartmentName = 'IT' 
where Id = 1
--ei luba mitmes tabelis korraga andmeid muuta

with EmployeesByDepartment
as
(
select Employee.Id, Name, Gender, DepartmentName
from Employee
join Department
on Department.Id = Employee.DepartmentId
)
update EmployeesByDepartment set DepartmentName = 'IT' 
where Id = 1

---kokkuvõte CTE-st
--1. kui CTE baseerub ühel tabelil, siis uuendus töötab
--2. kui CTE baseerub mitmel tabelil, siis tuleb veateade
--3. kui CTE baseerub mitmel tabelil ja tahame muuta ainult ühte tabelit, siis uuendus saab tehtud

---korduv CTE
--CTE, mis iseendale viitab, kutsutakse korduvaks CTE-ks
--kui tahad andmeid näidata hierarchiliselt

truncate table Employee

insert into Employee
values (1, 'Tom', 2),
(2, 'Josh', NULL),
(3, 'Mike', 2),
(4, 'John', 3),
(5, 'Pam', 1),
(6, 'Mary', 3),
(7, 'James', 1),
(8, 'Sam', 5),
(9, 'Simon', 1)

select * from Employee

--üks võimalus on teha self join
-- ja kuvada NULL veeru asemel Super Boss
select Emp.Name as [Employee Name],
ISNULL(Manager.Name, 'Super Boss') as [Manager Name]
from dbo.Employee Emp
left join Emploee Manager
on Emp.ManagerId = Manager.Id

---
with EmployeesCTE(Id, Name, ManagerId, [Level])
as
(
	select Employee.Id, Name, ManagerId, 1
	from Employee
	where ManagerId is null

	union all

	select Employee.Id, Employee.Name,
	Employee.ManagerId, EmployeesCTE.[Level] + 1
	from Employee
	join EmployeesCTE
	on Employee.ManagerId = EmployeesCTE.Id
)
select EmpCTE.Name as Employee, ISNULL(MgrCTE.Name, 'Super Boss') as Manager,
EmpCTE.[Level]
from EmployeesCTE EmpCTE
left join EmployeesCTE MgrCTE
on EmpCTE.ManagerId = MgrCTE.Id

--PIVOT
create table ProductsSales
(
SalesAgent nvarchar(50),
SalesCountry nvarchar(50),
SalesAmount int
)

insert into ProductsSales
values ('Tom', 'UK', 200),
('John', 'Us', 180),
('John', 'UK', 260),
('David', 'India', 450),
('Tom', 'India', 350),
('David', 'US', 200),
('Tom', 'US', 130),
('John', 'India', 540),
('John', 'UK', 120),
('David', 'UK', 220),
('John', 'UK', 420),
('David', 'US', 320),
('Tom', 'US', 340),
('Tom', 'UK', 660),
('John', 'Inida', 430),
('David', 'India', 230),
('David', 'India', 280),
('Tom', 'UK', 480),
('John', 'UK', 360),
('David', 'UK', 140)

select * from ProductsSales

select SalesCountry, SalesAgent, sum(SalesAmount) as Total
from ProductsSales
group by SalesCountry, SalesAgent
order by SalesCountry, SalesAgent

--pivot näide
select SalesAgent, India, US, UK
from ProductsSales
pivot
(
sum(SalesAmount) for SalesCountry in ([India], [US], [UK])
)
as PrivotTable
---päring muudab unikaalsete veergude väärtust (India, US ja UK) SalesCountry veerus
---omaette veergudeks koos veergude SalesAmount liitmisega.


create table ProductSalesWithId
(
Id int primary key,
SalesAgent nvarchar(50),
SalesCountry nvarchar(50),
SalesAmount int
)

insert into ProductSalesWithId
values ('Tom', 'UK', 200),
('John', 'Us', 180),
('John', 'UK', 260),
('David', 'India', 450),
('Tom', 'India', 350),
('David', 'US', 200),
('Tom', 'US', 130),
('John', 'India', 540),
('John', 'UK', 120),
('David', 'UK', 220),
('John', 'UK', 420),
('David', 'US', 320),
('Tom', 'US', 340),
('Tom', 'UK', 660),
('John', 'Inida', 430),
('David', 'India', 230),
('David', 'India', 280),
('Tom', 'UK', 480),
('John', 'UK', 360),
('David', 'UK', 140)

select * from ProductSalesWithId

---
select SalesAgent, India, US, UK
from ProductSalesWithId
pivot
(
	sum(SalesAmount) for SalesCountry in ([India], [US], [UK])
)
as PivotTable

---põhjuseks on id veeru olemasolu ProductSalesWithId, mida võetakse arvesse
--- pööramise ja grupeerimise järgi
select SalesAgent, India, US, UK
from
(
	select SalesAgent, SalesCountry, SalesAmount from ProductSalesWithId
)
as SourceTable
privot
(
sum(SalesAmount) for SalesCountry in (India, US, UK)
)
as PivotTable

--UNPIVOT
--kasutada ProductSalesWithId

select Id, FromAgentOrCountry, CountryOrAgent
from
(
	select SalesAgent, SalesCountry, SalesAmount
	from ProductSalesWithId
) as SourceTable

UNPIVOT
(
	CountryOrAgent for FromAgentOrCountry in (SalesAgent, SalesCountry)
)
as PrivotTable


---transactions
--transaction jälgib härgmisi samme:
-- 1.selle algus
-- 2.käivitab DB käske
-- 3.kontrollib vigu. Kui esineb viga, siis taastab algse oleku

create table MailingAddress
(
Id int not null primary key,
EmployeeNumber int,
HouseNumber nvarchar(50),
StreetAddress nvarchar(50),
City nvarchar(10),
PostalCode nvarchar(20)
)

select * from MailingAddress

insert into MailingAddress
values (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW')

create table PhysicalAddress
(
Id int not null primary key,
EmployeeNumber int,
HouseNumber nvarchar(50),
StreetAddress nvarchar(50),
City nvarchar(10),
PostalCode nvarchar(20)
)

insert into PhysicalAddress
values (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW')

create proc spUpdateAddress
as begin 
	begin try
		begin transaction
			update MailingAddress set City = 'LONDON'
			where MailingAddress.Id = 1 and EmployeeNumber = 101

			update PhysicalAddress set City = 'LONDON'
			where PhysicalAddress.Id = 1 and EmployeeNumber = 101
		commit transaction
	end try
	begin catch
		rollback tran
	end catch
end

spUpdateAddress

select * from MailingAddress
select * from PhysicalAddress

---kui teine uuendus ei lähe läbis, siis esimene ei lähe ka
--kõik uuendused peavad läbi minema


-- tund 11 14.05.2025
-- transaction ACID test

--edukas transaction peab läbima ACID testi:
-- A - atomic e aatomlikus
-- C - consistent e järjepidevus
-- I - isolated e isoleeritud
-- D - durable e vastupidav

--- Atomic - kõik tehingud e transactionid on kas edukalt täidetud või
-- need lükatakse tagasi. Nt, mõlemad käsud peaksid alati õnnestuma.
-- Andmebaas teeb sellisel juhul: võtab esimese update tagasi ja veeretab selle algasendisse e taastab algsed andmed

--- Consistent - Kõik transactioni puutuvad andmed järjestatakse loogiliselt järjepidevasse olekusse.
-- Nt, kui laos saadaval olevaid esemete hulka vähendatakse,
-- siis tabelis peab olema vastav kanne. Invetuur ei saa lihtsalt kaduda.

--- Isolated - Transaction peab andmeid mõjutama, sekkumata teistesse samaaegsetesse transactionitesse.
-- See takistab andmete muutmist, mis põhinevad sidumata tabelitel.
-- Nt, muudatused kirjas, mis hiljem tagasi muudetakse.
-- Enamik DB-d kasutab tehingute isoleerimise säilitamiseks lukustamist

--- Durable - Kui muudatus on tehtud, siis see on püsiv.
-- Kui on süsteemiviga või voolukatkestus ilmneb enne käskude komplekti valimist,
-- siis tühistatakse need käsud ja andmed taastatakse algsesse olekusse.
-- Taasatamine toimub peale süsteemi taaskäivitamist.

--subqueries
--product sales tabel tühjaks
drop view vTotalSalesByProduct
truncate table Product
drop table Product

create table Product
(
Id int identity primary key,
Name nvarchar(50),
Description nvarchar(250)
)

truncate table ProductSales
drop table ProductSales

create table ProductSales
(
Id int primary key identity,
ProductId int foreign key references Product(Id),
UnitPrice int,
QuantitySold int
)

insert into Product
values ('TV', '52 Inch black color LCD TV'),
('Laptop', 'Very thin black color laptop'),
('Desktop', 'HP high preformance desktop')

insert into ProductSales
values (3, 450, 5),
(2, 250, 7),
(3, 450, 4),
(3, 450, 9)

select * from Product
select * from ProductSales

--kirjutame päringu, mis annab infot
select Id, Name, Description
from Product
where Id not in (select distinct ProductId from ProductSales)

--enamus juhtudel saab subqueriet asendada JOIN-ga
-- teeme sama päringu JOIN-ga
select Product.Id, Name, Description
from Product
left join ProductSales
on Product.Id = ProductSales.ProductId
where ProductSales.ProductId is null

--teeme subqueri, kus kasutame select-i. Kirjutame päringu,
--saame teada NAME ja TotalQuantity veeru andmeid
select Name,
(select sum(QuantitySold) from ProductSales where ProductId = Product.Id) as
[Total Quantity]
from Product
order by Name

--sama tulemus kasutades joini
select Product.Name, sum (QuantitySold) as TotalQuantity
from Product
left join ProductSales on ProductId = ProductSales.ProductId
group by Name
order by Name

---subquaryt saab subquery sisse panna
-- subquerid on alati sulgudes ja neid nimetatakse sisemisteks päringuteks

truncate table Product
truncate table ProductSales

drop table Product
drop table ProductSales

create table Product
(
Id int identity primary key,
Name nvarchar(50),
Description nvarchar(250)
)


create table ProductSales
(
Id int primary key identity,
ProductId int foreign key references Product(Id),
UnitPrice int,
QuantitySold int
)

--sisestame näidisandmed Product tabelisse:
declare @Id int
set @Id = 1
while (@Id <= 150000)
begin
	insert into Product values ('Product - ' + cast(@Id as nvarchar(20)),
	'Product - ' + cast(@Id as nvarchar(20)) + 'Description')

	print @Id
	set @Id = @Id + 1
end

declare @RandomProductId int
declare @RandomUnitPrice int
declare @RandomQuantitySold int

--ProductId
declare @LowerLimitForProductId int
declare @UpperLimitForProductId int

set @LowerLimitForProductId = 1
set @UpperLimitForProductId = 1000000

--unit price
declare @LowerLimitForUnitPrice int
declare @UpperLimitForUnitPrice int

set @LowerLimitForUnitPrice = 1
set @UpperLimitForUnitPrice = 1000

-- QuantitySold
declare @LowerLimitForQuantitySold int
declare @UpperLimitForQuantitySold int

set @LowerLimitForQuantitySold = 1
set @UpperLimitForQuantitySold = 10

declare @Counter int
set @Counter = 1

while(@Counter <20000000)
begin
	select @RandomProductId = round(((@UpperLimitForProductId -
	@LowerLimitForProductId) * Rand() + @LowerLimitForProductId), 0)

	select @RandomUnitPrice = round(((@UpperLimitForUnitPrice -
	@LowerLimitForUnitPrice) * Rand() + @LowerLimitForUnitPrice), 0)

	select @RandomQuantitySold = round(((@UpperLimitForQuantitySold -
	@LowerLimitForQuantitySold) * Rand() + @LowerLimitForQuantitySold), 0)

	insert into ProductSales
	Values (@RandomProductId, @RandomUnitPrice, @RandomQuantitySold)

	print @Counter
	set @Counter = @Counter + 1
end

select * from Product
select * from ProductSales

--võrdleme subquerit ja JOIN-i
select Id, Name, Description
from Product
where Id in
(
select Product.Id from ProductSales
)
--11983972 rida 1 minut ja 1 sekund

--teeme cache puhtaks, et uut päringut ei oleks kuskile vahemällu salvestatud
checkpoint;
go
dbcc DROPCLEANBUFFERS; --puhastab päringu cache
go
dbcc FREEPROCCACHE; --puhastab täitva planeeritud cache-i
go

--teeme sama tabeli peale inner join päringu
select distinct Product.Id, Name, Description
from Product
inner join ProductSales
on Product.Id = ProductSales.ProductId
-- 222,559 rida 01 sekundiga
-- teeme vahemälu puhtaks

--CURSOR-d

--- relatsiooniliste DB-de haldussüsteemid saavad väga hästi hakkama
--- SETS-ga. SETS lubab mitut päringut kombineerida üheks tulemuseks
--- Sinna alla käivad UNION, INTERSECT ja EXCEPT

update ProductSales set UnitPrice = 50
where ProductSales.ProductId = 101

--- kui on vaja rea kaupa andmeid töödelda, siis kõige parem oleks kasutada Cursoreid.
--- Samas on need jõudlusele halvad ja võimalusel vältida.
--- Soovitav oleks kasutada JOIN-i

--- Cursorid jagunevad omakorda neljaks:
--1. Forward-Only e edasi-ainult
--2. Static e staatilised
--3. Keyset e võtmele seadistatud
--4. Dynamic e dünaamiline

-- Cursori näide:
if the ProductName = 'Product - 55', set UnitPrice to 55

--nüüd algab õige cursor
declare @ProductId int
--deklareerime cursori
declare ProductIdCursor cursor for
select ProductId from ProductSales
-- open avaldusega täidab select avaldust
-- ja sisestab tulemuse
open ProductIdCursor

fetch next from ProductIdCursor into @ProductId
--kui tulemuses on veel ridu, siis @@FETCH_STATUS on 0 
while(@@FETCH_STATUS = 0)
begin
	declare @ProductName nvarchar(50)
	select @ProductName = Name from Product where Id = @ProductId

	if(@ProductName = 'Product - 55')
	begin
		update ProductSales set UnitPrice = 55 where ProductId = @ProductId
	end

	else if(@ProductName = 'Product - 65')
	begin 
		update ProductSales set UnitPrice = 65 where @ProductId = @ProductId
	end

	else if(@ProductName = 'Product - 1000')
	begin
		update ProductSales set UnitPrice = 1000 where ProductId = @ProductId
	end

	fetch next from ProductIdCursor into @productId
end
--vabastab rea seadistuse e suleb cursori
close ProductIdCursor
-- vabastab ressursid, mis on seotud cursoriga
deallocate ProductIdCursor

--vaatame, kas read on uuendatud
--selleks kasutada join ja where
select Name, UnitPrice
from Product join
ProductSales on Product.Id = ProductSales.ProductId
where (Name = 'Product - 55' or Name = 'Product - 65' or Name = 'Product - 1000')

-- asendame cursorid joiniga
update ProductSales
set UnitPrice =
	case
		when Name = 'Product - 55' then 155
		when Name = 'Product - 65' then 165
		when Name like 'Product - 1000' then 10001
	end
from ProductSales
join Product
on product.Id = ProductSales.ProductId
where Name = 'Product - 55' or Name = 'Product - 65' or 
Name like 'Product - 1000'

-- vaatame tulemust uuesti
select Name, UnitPrice
from Product join
ProductSales on Product.Id = ProductSales.ProductId
where (Name = 'Product - 55' or Name = 'Product - 65' or Name = 'Product - 1000')

-- 

--tabelite info 
--nimekiri tabelitest
select * from SYSOBJECTS where xtype = 'S'

-- IT - internal table
-- P - stored procedure
-- PK - primary key constraint
-- S - system table
-- SQ - service queue
-- U - user table
-- V - view

select * from sys.tables
-- nimekiri tabelitest ja view-st
select * from INFORMATION_SCHEMA.TABLES

-- kui soovid erinevaid objektitüüpe vaadata, siis kasuta XTYPE süntaksit
select distinct XTYPE from sysobjects

-- annab teada, kas selle nimega tabel on juba olemas
if not exists (select * from INFORMATION_SCHEMA.TABLES where TABLE_NAME = 'Employee')
begin
	create table Employee
	(
	Id int primary key,
	Name nvarchar(30),
	ManagerId int
	)
		print 'Tabel Employee created'
	end
	else
	begin
		print 'Table Employee already exists'
	end


--- saab kasutada ka sisseehitatud funktsiooni: OBJECT_ID()
if OBJECT_ID('Employee') is null
begin
	-- siia saab lisada tabeli tegemise koodi
	print 'Table created'
end
else
begin
	print 'Table already exists'
end

-- tahame sama nimega tabelit ära kustutada ja siis uuesti luua
-- kasutame selleks OBJECT_ID
if OBJECT_ID('Employee') is not null
begin
    drop table Employee
end
create table Employee
(
    Id int primary key,
	Name nvarchar(30),
	ManagerId int
)

alter table Employee
add Email nvarchar(50)

-- kui teha uuesti veeru kontrollimist ja loomist
if not exists(select * from INFORMATION_SCHEMA.COLUMNS where
COLUMN_NAME = 'Email' and TABLE_NAME = 'Employee' and TABLE_SCHEMA = 'dbo')
begin
	alter table Employee
	add Email nvarchar(50)
end
else
begin
	print 'Column already exists'
end

--kontrollime, kas minig nimega veerg on olemas
if COL_LENGTH('Employee', 'Email') is not null
begin
	print 'Column already exists'
end
else
begin
	print 'Column does not exist'
end

--- MERGE
--- Lubab teha sisestamist, uuendamist ja kustutamist
--- ei pea kasutama mitut käsku

-- merge puhul peab alati olema vähemalt kaks tabelit:
-- 1. algallika tabel e sourcce table
-- 2. sihtmärk tabel e target table

-- ühendab sihttabeli lähtetabeliga ja kasutab mõlemas tabelis ühist veergu
-- koodinäide:
merge [TARGET] as T
using [SOURCE] as S
	on [JOIN_CONDITIONS]
when matched then
	[UPDATE_STATEMENT]
when not matched by target then
	[INSERT_STATEMENT]
when not matched by source then
	[DELETE_STATEMENT]

create table StudentSource
(
Id int primary key,
Name nvarchar(20)
)
go
insert into StudentSource values(1, 'Mike')
insert into StudentSource values(2, 'Sara')
go
create table StudentTarget
(
Id int primary key,
Name nvarchar(20)
)
go
insert into StudentTarget values(1, 'Mike M')
insert into StudentTarget values(3, 'John')
go

-- 1. kui leitakse klappiv rida, siis StudentTarget tabel on uuendatud
-- 2. kui read on StudentSource tabelis olemas, aga neid ei ole StudentTarget-s,
-- siis puuduvad read sisestatakse
-- 3. kui read on olemas StudentTarget-s, aga mitte StudentSource-s, siis StudentTarget
-- tabelis read kustutatakse.
merge StudentTarget as T
using StudentSource as S
on T.Id = S.Id
when matched then
	update set T.Name = S.Name
when not matched by target then 
	insert (Id, Name) values(S.Id, S.Name)
when not matched by source then
	delete;

-- tabelid tühjaks
truncate table StudentTarget
truncate table StudentSource

insert into StudentSource values(1, 'Mike')
insert into StudentSource values(2, 'Sara')
go
insert into StudentTarget values(1, 'Mike M')
insert into StudentTarget values(3, 'John')
go

merge StudentTarget as T
using StudentSource as S
on T.Id = S.Id
when matched then
	update set T.Name = S.Name
when not matched by target then
	insert (Id, Name) values(S.Id, S.Name);

select * from StudentTarget
select * from StudentSource

--- transaction-d

-- rühm käske, mis muudavad DB-s salvestatud andmeid. Tehingut käsitletakse
-- ühe tööüksusena. Kas kõik käsud õnnestuvad või mitte.
-- Kui üks tehing sellest ebaõnnestub,
-- siis kõik juba muudetud andmed muudetakse tagasi.

create table Account
(
Id int primary key,
AccountName nvarchar(25),
Balance int
)

insert into Account values(1, 'Mark', 1000)
insert into Account values(2, 'Mary', 1000)

-- transaction
-- mõlemad uuendatavad käsud saavad ära tehtud

begin try
	begin transaction
		update Account set Balance = Balance - 100 where Id = 1
		update Account set Balance = Balance + 100 where Id = 2
	commit transaction
	print 'Transaction Commited'
end try
begin catch
	rollback tran
	print 'Transaction rolled back'
end catch

select * from Account

--- mõned levinumad probleemid:
-- 1. Dirty read e must lugemine
-- 2. Lost Updates e kadunud uuendused
-- 3. Nonreapeatable reads e kordumatud lugemised
-- 4. Phantom read e fantoom lugemine

--- Kõik eelenvad probleemid lahendatakse ära, kui lubatakse igal ajal
--- korraga ühel kasutajal ühe tehingu teha. Selle tulemusel kõik tehingud
--- satuvad järjekorda ja neil võib tekida vajadus kaua oodata, enne
--- kui võimalus tehingut teha saabub.

--- Kui lubada samaaegselt kõik tehingud ära teha, siis see omakorda tekitab probleeme
--- Probleemi lahendamiseks pakub MSSQL server erinevaid tehinguisolatsiooni tasemeid,
--- et tasakaalustada samaaegsete andmete CRUD(create, read, update ja delete) 

-- 1. read uncommited e lugemine ei ole teostatud
-- 2. read commited e lugemine tehtud
-- 3. repeatable e korduv lugemine
-- 4. snapshot e kuvatõmmis
-- 5. serializable e serialiseerimine

---igale juhtumile tuleb läheneda juhtumipõhiselt ja mida vähem valet lugemist tuleb, seda aeglasem

--dirty read näide
create table Inventory
(
Id int identity primary key,
Product nvarchar(100),
ItemInStock int
)
go
insert into Inventory values('iPhone', 10)
select * from Inventory

-- 1 käskluse
-- 1 transaction
begin tran
update Inventory set ItemInStock = 9 where Id = 1
--kliendile tuleb arve
waitfor delay '00:00:15'
--ebapiisav saldojääk, teeb rollback-i
rollback tran

-- 2. käsklus
-- samal ajal tegin uue päringuga akna,
-- kus kohe peale esimest käsklust käivitan
-- teise
-- 2 transaction
set tran isolation level read uncommitted
select * from Inventory where Id = 1

-- 3 käsklus
-- nüüd panen selle käskluse tööle
-- käivitada, kui käsklus 1 on möödas
select * from Inventory (nolock) 
where Id = 1

-- lost update probleem

select * from Inventory

set tran isolation level repeatable read
-- 1 transaction
begin tran
declare @ItemsInStock int

select @ItemsInStock = ItemInStock
from Inventory where Id = 1

waitfor delay '00:00:10'
set @ItemsInStock = @ItemsInStock - 1

update Inventory
set ItemInStock = @ItemsInStock 
where Id = 1

print @ItemsInStock
commit transaction

-- 2 käsklus
-- samal ajal panen teise transactioni tööle
-- teisest päringust
set tran isolation level repeatable read
begin tran
declare @ItemsInStock int

select @ItemsInStock = ItemInStock
from Inventory where Id = 1

waitfor delay '00:00:01'
set @ItemsInStock = @ItemsInStock - 2

update Inventory
set ItemInStock = @ItemsInStock where Id = 1

print @ItemsInStock
commit tran

--- non repeatable read näide

--- see juhtub, kui üks transaction loeb samu andmeid kaks korda
--- ja teine transaction uuendab neid andmeid esimese ning 
--- teise käsu vahel esimese transactioni jooksutamise ajal

-- 1 transaction
begin tran
select ItemInStock from Inventory
where Id = 1

waitfor delay '00:00:10'

select ItemInStock from Inventory
where Id = 1
commit tran

-- panen nüüd tran 2 käima
update Inventory set ItemInStock = 5
where Id = 1


-- panen nüüd tran 2 käima
update Inventory set ItemInStock = 5
where Id = 1
--- non repeatable read probleemi lahendamiseks kasutatakse tran 1 ees:
--- set tran isolation level repeatable read

--- phantom read näide
create table Employee
(
Id int primary key,
Name nvarchar(25)
)

insert into Employee values(1, 'Mark')
insert into Employee values(3, 'Sara')
insert into Employee values(100, 'Mary')

-- tran 1
set tran isolation level serializable

begin tran
select * from Employee where Id between 1 and 3

waitfor delay '00:00:10'
select * from Employee where Id between 1 and 3
commit tran

-- 2 käsklus
insert into Employee
values(2, 'Marcus')

--- vastuseks tuleb: Mark ja Sara. Marcust ei näita, aga peaks
--- erinevus korduvlugemisega ja serialiseerimisega
-- korduv lugemine hoiab ära ainult kordumatud lugemised
-- serialiseerimine hoiab ära kordumatud lugemised ja
-- phantom read probleemid
-- isolatsioonitase tagab, et ühe tehingu loetud andmed ei 
-- takistaks muid transactioneid

-- DEADLOCK
-- kui andmebaasis tekkib ummikseis
create table TableA
(
Id int identity primary key,
Name nvarchar(50)
)
go
insert into TableA values('Mark')
go

create table TableB
(
Id int identity primary key,
Name nvarchar(50)
)
go
insert into TableA values('Mary')
go
--transaction
-- samm nr 1
begin tran
update TableA set Name = 'Mark Transaction 1' where Id = 1

-- server 2
-- samm nr2
begin tran
update TableA set
Name = 'Mark Transaction 2'
where Id = 1

--samm nr 3
update TableB set
Name = 'Mary Transaction 1'
where Id = 1

commit tran

-- samm nr 4
update TableB set
Name = 'Mary Transaction 2'
where Id = 1
commit tran

truncate table TableA
truncate table TableB
--- Kuidas SQL server tuvastab deadlocki?
--- Lukustatakse serveri lõim, mis töötab vaikimisi iga 5 sek järel
--- et tuvastada ummikuid. Kui leiab deadlocki, siis langeb
--- deadlocki intervall 5 sek-lt 100 millisekundini.

--- Mis juhtub deadlocki tuvastamisel
--- Tuvastamisel lõpetab DB-mootor deadlocki ja valib ühe lõime
--- Seejärel keeratakse deadlockiohvri tehing tagasi ja
--- Tagastab rakenusele viga 1205. Ohvrit tehingu tagasitõmbamine
--- vabastab kõik selle transactioni valduses olevad lukud.
--- See võimaldab teistel transactionitel blokeringut tühistada ja edasi liikuda.

---DEADLOCK_PRIORITY
--- 1. Vaikimisi on see Normali peal
--- 2. Saab seadistada LOW, NORMAL ja HIGH peale
--- 3. Saab seadistada ka nr väärtusena -10-st kuni 10-ni

--- Ohvri valimise kriteeriumid
--- 1. Kui prioriteedid on erinevad, siis kõige madalama tähtsusega valitakse ohvriks
--- 2. Kui mõlemal sessioonil on sama prioriteet, siis valitakse ohvriks transaction,
--- mille tagasi viimine on kõige vähem ressurssi nõudev.
--- 3. Kui mõlemal sessioonil on sama prioriteet ja sama ressursi kulutamine, siis ohver valitakse juhuslikuse alusel

insert into TableA values ('Mark')
insert into TableA values ('Ben')
insert into TableA values ('Todd')
insert into TableA values ('Pam')
insert into TableA values ('Sara')

insert into TableB values ('Mary')

--- tran 1
--- samm nr 1
begin tran
update TableA set Name = Name + 'Transaction 1' where Id in (1, 2, 3, 4, 5)

-- server 2
-- samm nr 2
set deadlock_priority high
go
begin tran
update TableB set Name = 
Name + 'Transaction 1' where Id = 1

--- samm nr 3
update TableB set Name = Name + 'Transaction 1' where Id in (1, 2, 3, 4, 5)

-- samm nr 4
update TableA set Name =
Name + 'Transaction 1' where Id
in (1, 2, 3, 4, 5)

-- samm 5 
commit tran

-- samm nr 6
commit tran 

-- deadlocki logimine
dbcc Traceon(1222, -1)

dbcc TraceStatus(1222, -1)

dbcc TraceOff(1222, -1)

-- vaja teha stored procedure: spTransaction1
-- sinna sisse vaja luua transaction, mis uuendab andmeid
-- tableA-s ja lõpus teeb TableB-s uuenduse
-- nende kahe uuenduse vahel on aeg 10 sek
-- TableA teksti uuendus on Mark Transaction 1
-- ja TableB uuendus on: Mary Transaction 1

Create procedure spTransaction1
as begin
	begin tran
	update TableA set Name = Name + 'Mark Transaction 1' where Id in (1, 2, 3, 4, 5)
	waitfor delay '00:00:10'
	update TableB set Name = Name + 'Mary Transaction 1' where Id in (1, 2, 3, 4, 5)
	commit tran
end
Create procedure spTransaction2
as begin
	begin tran
	update TableA set Name = Name + 'Mark Transaction 2' where Id in (1, 2, 3, 4, 5)
	waitfor delay '00:00:10'
	update TableB set Name = Name + 'Mary Transaction 2' where Id in (1, 2, 3, 4, 5)
	commit tran
end
select * from TableA
select * from TableB

-- errorlogi kuvamine
execute sp_readerrorlog

-- kuidas koodi abil vaadata errorit
select OBJECT_NAME ([OBJECT_ID]) -- ei ole hetkel objekti id-d
from sys.partitions
where hobt_id = 1234567890 -- numbrite jada

-- muuta spTransaction1
-- peab kasutama vea käsitlemist try ja cathciga
-- update mitte muuta
-- kui transaction lõppeb, siis tuleb: select 'Transaction Successful'
-- catchi sees on omakorda if ja tingimuseks on ERROR_NUMBER() = 1205

alter proc spTransaction1
as begin
	begin tran
		begin try
			update TableA set Name = Name + 'Mark Transaction 1' where Id in (1, 2, 3, 4, 5)
			waitfor delay '00:00:10'
			update TableB set Name = Name + 'Mary Transaction 1' where Id in (1, 2, 3, 4, 5)
			commit tran
			select 'Transaction Successful'
		end try
		begin catch
			-- vaatab, kas see error on deadlocki oma
			if ERROR_NUMBER() = 1205
			begin
			select 'Deadlock. Transaction dailed. Please retry'
			end

			rollback
		end catch
end

alter proc spTransaction2
as begin
	begin tran
		begin try
			update TableA set Name = Name + 'Mark Transaction 2' where Id in (1, 2, 3, 4, 5)
			waitfor delay '00:00:10'
			update TableB set Name = Name + 'Mary Transaction 2' where Id in (1, 2, 3, 4, 5)
			commit tran
			select 'Transaction Successful'
		end try
		begin catch
			-- vaatab, kas see error on deadlocki oma
			if ERROR_NUMBER() = 1205
			begin
			select 'Deadlock. Transaction dailed. Please retry'
			end

			rollback
		end catch
end

exec spTransaction1
exec spTransaction2

SELECT
    [s_tst].[session_id],
    [s_es].[login_name] AS [Login Name],
    DB_NAME(s_tdt.database_id) AS [Database],
    [s_tdt].[database_transaction_begin_time] AS [Begin Time],
    [s_tdt].[database_transaction_log_bytes_used] AS [Log Bytes],
    [s_tdt].[database_transaction_log_bytes_reserved] AS [Log Rsvd],
    [s_est].text AS [Last T-SQL Text],
    [s_eqp].[query_plan] AS [Last Plan]
FROM
    sys.dm_tran_database_transactions [s_tdt]
JOIN
    sys.dm_tran_session_transactions [s_tst]
on
    [s_tst].[transaction_id] = [s_tdt].[transaction_id]
JOIN
    sys.[dm_exec_sessions] [s_es]
ON [s_es].[session_id] = [s_tst].[session_id]
JOIN 
    sys.dm_exec_connections AS [s_ec]
ON 
    [s_ec].[session_id] = [s_tst].[session_id]
LEFT OUTER JOIN 
    sys.dm_exec_requests AS [s_er]
ON [s_er].[session_id] = [s_tst].[session_id]
CROSS APPLY 
    sys.dm_exec_sql_text([s_ec].[most_recent_sql_handle]) AS [s_est]
OUTER APPLY 
    sys.dm_exec_query_plan([s_er].[plan_handle]) AS [s_eqp]
ORDER BY 
    [Begin Time] ASC;
GO














