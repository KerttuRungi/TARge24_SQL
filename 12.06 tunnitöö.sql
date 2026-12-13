---trigger 1 uue kliendi lisamise teavitus
create trigger trg_NewCustomerNotice
on SalesLT.Customer
after insert
as
begin
    print 'Uus klient lisatud!'
end

---trigger 2 toote kustutamise keelamine
go
create trigger trg_PreventProductDelete
on SalesLT.Product
instead of delete
as
begin
    raiserror('Toodet ei saa kustutada.', 16, 1)
end
go
--- trigger 3 toote muutmisel tulev teavitus
create trigger trg_ProductUpdated
on SalesLT.Product
after UPDATE
as
begin
    print 'Toode muudetud.'
end

---Testid
-- kliendi lisamine
insert into SalesLT.Customer (FirstName, LastName, EmailAddress, CompanyName, Phone, PasswordHash, PasswordSalt)
values ('Mari', 'Mets', 'marimets@gmail.com', 'Mets OÜ', '555-1000', '1234absd', 'abcd1234')
-- toote kustutamine
delete from SalesLT.Product where ProductID = 680
-- toote uuendamine
update SalesLT.Product
set ListPrice = 88.88
where ProductID = 680

---Mis on trigger?
-- Trigger on seadistatud reegel, mis käivitub automaatselt, siis kui teha toiminguid tabeliga.

---Transactioni vead
-- Dirty read
-- Sessioon 1
begin tran
update SalesLT.Product set ListPrice = 999 where ProductID = 680
-- Sessioon 2
set tran isolation level read uncommitted
select ListPrice from SalesLT.Product where ProductID = 680

--Lost update
-- Sessioon 1
begin tran
update SalesLT.Product set ListPrice = 110 where ProductID = 680

-- Sessioon 2
update SalesLT.Product set ListPrice = 120 where ProductID = 680
commit

-- Sessioon 1
commit

--Nonrepeatable read
set tran isolation level read uncommitted
begin tran
select ListPrice from SalesLT.Product where ProductID = 680;
waitfor delay '00:00:10';
select ListPrice from SalesLT.Product where ProductID = 680;
commit

-- Sessioon 2
update SalesLT.Product SET ListPrice = 150 where ProductID = 680;

--Phantom read
begin tran
select * from SalesLT.Product where Color = 'Red'
waitfor delay '00:00:10'
select * from SalesLT.Product where Color = 'Red'
commit

-- Sessioon 2
insert into SalesLT.Product (Name, ProductNumber, Color, StandardCost, ListPrice, SellStartDate)
values ('UusToode', 'UUS123', 'Red', 50.00, 70.00, GETDATE());

--Deadlock
-- Sessioon 1
begin tran
update SalesLT.Product SET ListPrice = 10 WHERE ProductID = 680;
waitfor delay '00:00:05'
update SalesLT.Customer SET Phone = '12345' where CustomerID = 1;
COMMIT

-- Sessioon 2
begin tran
update SalesLT.Customer SET Phone = '99999' where CustomerID = 1;
waitfor delay '00:00:05';
update SalesLT.Product SET ListPrice = 20 where ProductID = 680
COMMIT


--- Õiguste andmine serveris
-- Kasutaja loomine
create login MariMets with password = 'abcd1234'
create user MariMets for login MariMets

-- Lugemisõiguse andmine ühele tabelile
grant select on SalesLT.Product to MariMets
