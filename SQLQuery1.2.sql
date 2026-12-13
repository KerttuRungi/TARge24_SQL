---Stored Procedure
Create Procedure spGetCustomers
as
Begin
	Select Title, FirstName from SalesLT.Customer
End
--SP esilekutsumine
spGetCustomers
exec spGetCustomers
execute spGetCustomers

---Funktsioon
Create function fn_ProductByName(@Name nvarchar(50))
Returns Table
as
Return (Select ProductID, Name, ListPrice, Size
from SalesLT.Product
where Name = @Name)

Select * from fn_ProductByName('Mountain Bike Socks, L')

---TEMP tabelid
--Local 
Create table #StoreDetails(Id int, Name nvarchar(20), Location nvarchar(30))
insert into #StoreDetails
values (1, 'H&M', 'Tallinn'),
(2, 'Zara', 'Germany'),
(3, 'Sportland', 'Tallinn'),
(4, 'UrbanOutfiters', 'USA')

select * from #StoreDetails

--Global
Create table ##Deliverer(Id int, Name nvarchar(20), CompanyName nvarchar(30), Rating int)
insert into ##Deliverer
values (1, 'John', 'Omniva', 4),
(2, 'Emma', 'DPD', 5),
(3, 'David', 'SmartPost', 3),
(4, 'Tom', 'Omniva', 5)

select * from ##Deliverer

---Indeks
select * from SalesLT.Product where ListPrice >10 and ListPrice <30

Create Index IX_Product_ListPrice
on SalesLT.Product (ListPrice ASC)

select * from SalesLT.Product

---Viewd
--1. View
create view vCustomerWithoutPassword
as
select Title, FirstName, MiddleName, LastName, CompanyName, SalesPerson
from SalesLT.Customer

select * from vCustomerWithoutPassword

--2. View joiniga
create view vProductWithNumber
as
select ProductID, ProductNumber
from SalesLT.Product
join SalesLT.ProductCategory on SalesLT.Product.ProductCategoryID = SalesLT.ProductCategory.ProductCategoryID;
go

select * from vProductWithNumber
