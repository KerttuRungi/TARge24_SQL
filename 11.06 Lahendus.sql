---1.
alter table dbo.Andmed
add Id int identity(1,1) primary key;
---2.
alter table dbo.Andmed
alter column Nimi nvarchar(25)

alter table dbo.Andmed
alter column Linn nvarchar(25)

alter table dbo.Andmed
alter column Aadress nvarchar(30)

alter table dbo.Andmed
alter column Telefon nvarchar(12)

alter table dbo.Andmed
alter column Sugu varchar(1)

--- Andmetüüpide vaatamine
select * from dbo.Andmed
select COLUMN_NAME, DATA_TYPE, CHARACTER_MAXIMUM_LENGTH
from INFORMATION_SCHEMA.COLUMNS
where TABLE_NAME = 'Andmed'

---3. 
update dbo.Andmed
set Linn = replace(Linn, '÷', 'ä')
where Linn like '%÷%'

---4.
select * from dbo.Andmed
where Nimi like '%k%'

---5.
select * from dbo.Andmed
where Nimi IS NULL OR Nimi = ''

---6.
select * from dbo.Andmed
where Sugu = 'M' and Linn = 'Pärnu'

---7.
select * from dbo.Andmed
where Aadress IS NULL OR Aadress = ''

---8.
select * from dbo.Andmed
where Telefon IS NULL OR Telefon = ''

---9.
select * from dbo.Andmed
where Palk = '0' 

---10.
select * from dbo.Andmed
where Palk = '0' OR Palk IS NULL

---11.
select * from dbo.Andmed
where Linn like '%-%'

---12. 
select * from dbo.Andmed
where S_nniaeg BETWEEN '1982-01-01' AND '1992-01-01'

---13.
select * from dbo.Andmed
WHERE try_cast(S_nniaeg as date) < '1900-12-31'

---14.
select top 10 * from dbo.Andmed
where  try_cast(S_nniaeg as date) IS NOT NULL
order by  try_cast(S_nniaeg as date) desc

---15.
select sum(try_cast(Palk as int)) as Palgafond
from dbo.Andmed

---16.
select Linn, sum(try_cast(Palk as int)) as LinnadePalgafond
from dbo.Andmed
group by Linn
