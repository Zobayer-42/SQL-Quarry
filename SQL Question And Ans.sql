--Q1 Write a query to retrieve last 5 those invoices record whose invoice total is equal to the sum of payment total & credit total.

select top 5*
from dbo.Invoices where InvoiceTotal = PaymentTotal+CreditTotal order by InvoiceID desc

--Q2 Write a query to retrieve those invoices record whose date is later then 01/01/2016 or invoice total is more than 500 and invoice total must be 
--greater than sum of payment total and credit total.

select * from dbo.Invoices where InvoiceDate > '2016-01-01' or (InvoiceTotal > 500  and InvoiceTotal > PaymentTotal+CreditTotal)

--Q3 Write a query to retrieve those invoices whose vendor states are all except ‘CA’, ‘NV’, ‘OR’ and invoice dates are later than 01/01/2016.

select i.*, v.VendorState from dbo.Invoices i inner join dbo.Vendors v 
on i.VendorID=v.VendorID
where v.VendorState not in ('CA','NV','OR') and i.InvoiceDate > '2012-03-01'

--Q4  Write a query to retrieve invoices from 01/05/2016 to 31/05/2016.

select * from Invoices where InvoiceDate between '2012-1-1' and '2012-12-1';

--Q5  Write a query to retrieve vendors whose vendor city starts with ‘SAN’.
 
select VendorCity from dbo.Vendors where VendorCity like 'SAN%'

--Q6 Write a query to retrieve vendors whose contact name has one of the following characters: a, e, i, o, u.

 select VendorContactFName+VendorContactLName as 'VendorName' from dbo.Vendors where VendorContactFName+VendorContactLName like '%[a,e,i,o,u]%'

--Q7 Write a query to find all vendors whose first letter of state starts with N and the next letter is one of A through J.

select * from dbo.Vendors where VendorState like 'N[A-J]%'

--Q8 Write a query to find all vendors whose first letter of state starts with N and the next letter is not in K through Y.

select * from dbo.Vendors where VendorState like 'N[^K-Y]%'

--Q9  Write a query to retrieve 11 through 20 records of vendors.

select * from dbo.Vendors order by VendorID asc offset 10 rows fetch next 10 rows only

--Q10  Write a group query to retrieve invoices those average of invoice total is more than 2000.

select InvoiceNumber, avg(InvoiceTotal) as 'Invoice Total' from dbo.Invoices group by InvoiceNumber having avg(InvoiceTotal) > 2000

--Q11  Give an example of CUBE operator.

select v.VendorID,  i.InvoiceNumber, sum(i.InvoiceTotal) as 'Invoice' from dbo.Vendors v inner join dbo.Invoices i
on v.VendorID=i.VendorID group by cube (v.VendorID, i.InvoiceNumber)

--Q12 Give an example of ROLLUP operator.

select v.VendorID,  i.InvoiceNumber, sum(i.InvoiceTotal) as 'Invoice' from dbo.Vendors v inner join dbo.Invoices i
on v.VendorID=i.VendorID group by rollup (v.VendorID, i.InvoiceNumber)

--Q13 Give an example of GROUPING SETS operator.

select v.VendorID,  i.InvoiceNumber, sum(i.InvoiceTotal) as 'Invoice' from dbo.Vendors v inner join dbo.Invoices i
on v.VendorID=i.VendorID group by grouping sets (v.VendorID, i.InvoiceNumber,(v.VendorID, i.InvoiceNumber),())

--Q14 Give an example of OVER clause.

select InvoiceDate, sum(InvoiceTotal) over (partition by InvoiceDate order by InvoiceID) from dbo.Invoices

--Q15 Write a subquery to retrieve vendors who have invoices.

select * from dbo.Vendors where VendorID in (select VendorID from dbo.Invoices)

--Q16 Give an example of ANY keyword.

select * from dbo.Invoices where InvoiceID > any (select top 2 InvoiceID from dbo.Invoices)
select * from dbo.Invoices where InvoiceID > any (select * from dbo.Invoices where InvoiceID in (3,4,5))

--Q17 Give an example of ALL keyword.

select * from dbo.Invoices where InvoiceID > all (select top 2 InvoiceID from dbo.Invoices)

--Q18 Give an example of SOME keyword.

select * from dbo.Invoices where InvoiceID > some (select top 2 InvoiceID from dbo.Invoices)

--Q19 Give an example of correlated subquery.

select * from (select * from dbo.Vendors) v where exists (select * from dbo.Invoices i where i.VendorID=v.VendorID)

--Q20 Give an example of EXISTS operator.

select * from (select * from dbo.Vendors) v where exists (select * from dbo.Invoices i where i.VendorID=v.VendorID)

--Q21 Give an example on CTE. ***
go 
with Inv as(select * from dbo.Invoices), 
Ven as (select * from dbo.Vendors)
select Ven.VendorName, Inv.InvoiceTotal from inv inner join Ven
on Inv.VendorID = Ven.VendorID ;
--sample
with mycte as (select * from dbo.Invoices) select * from mycte 

--Q22  Insert a vendor record.

INSERT INTO [dbo].[Vendors] ([VendorName],[VendorAddress1],[VendorAddress2],[VendorCity],[VendorState],[VendorZipCode]
,[VendorPhone],[VendorContactLName],[VendorContactFName],[DefaultTermsID],[DefaultAccountNo])
     VALUES
('Zobayer','Uttara','Sector 12','Uttara','Dh',1230,01957966833,'Ahmed','Mohim',1,100)

--Q23 Delete a vendor record.

select * from dbo.Vendors where VendorZipCode ='1230'
Delete from dbo.Vendors where VendorZipCode ='1230'

--Q24 Write a code to merge two row. ***

merge dbo.InvoiceArchive a -- target table
using dbo.Invoices b       -- sourse table
on a.InvoiceId = b.InvoiceId
when matched and b.Paymentdate is not null
then 
update set 
a.Invoicetotal = b.Invoicetotal,
a.paymenttotal = b.paymenttotal,
a.credittotal = b.credittotal
when not matched 
then
INSERT(InvoiceId,VendorID,InvoiceNumber,InvoiceDate,InvoiceTotal,PaymentTotal,CreditTotal,TermsID,InvoiceDueDate,PaymentDate)
VALUES (InvoiceId,VendorID,InvoiceNumber,InvoiceDate,InvoiceTotal,PaymentTotal,CreditTotal,TermsID,InvoiceDueDate,PaymentDate);

--Q25 CASE function. ***

select TermsID,TermsDescription,TermsDueDays,

(case TermsID when 1 then 'One' when 2 then 'Two' when 3 then 'Three'
else 'More then Three'end)SimpleCase, --Simple Case

(case when TermsID=1 then 'One' when TermsID=2 then 'Two' when TermsID=3 then 'Three'
else 'More then Three'end)SearchCase --Search Case
from dbo.Terms

--Q26 IIF and CHOOSE functions. 

select IIF (TermsDueDays > 20 , 'This is True', 'This is False ') as MyIIF, * from dbo.Terms

select choose(3,'a','b','c')

--Q27 COALESCE and ISNULL functions.

select coalesce (null, null,10,null,20)
SELECT COALESCE(PaymentDate, NULL, '2025-12-12') FROM DBO.Invoices

SELECT ISNULL(PaymentDate,'2025-12-12') FROM DBO.Invoices

--Q28 GROUPING function

select b.VendorID, a.InvoiceDate, sum(InvoiceTotal) as 'Total' from dbo.Invoices a inner join dbo.Vendors b 
on a.VendorID = b.VendorID
group by rollup (b.VendorID, a.InvoiceDate, a.InvoiceTotal)

select (case when grouping (b.VendorID)= 1 then '1010' else b.VendorID end )VendorID, 
(case when grouping (a.InvoiceDate)= 1 then '2025-12-31' else a.InvoiceDate end )InvoiceDate, 
sum(InvoiceTotal) as 'Total' from dbo.Invoices a inner join dbo.Vendors b 
on a.VendorID = b.VendorID
group by rollup (b.VendorID, a.InvoiceDate, a.InvoiceTotal)

--Q29 Ranking functions (ROW_NUMBER, RANK, DENSE_RANK, NTILE)

select row_number() over (order by invoiceid) as Row_ID, VendorID from dbo.Invoices
select row_number() over (partition by vendorid order by invoiceid) as Row_ID, VendorID from dbo.Invoices

select RANK() over (order by invoiceid) as Row_ID, VendorID from dbo.Invoices
select RANK() over (partition by vendorid order by invoiceid) as Row_ID, VendorID from dbo.Invoices

select DENSE_RANK() over (order by invoiceid) as Row_ID, VendorID from dbo.Invoices
select DENSE_RANK() over (partition by vendorid order by invoiceid) as Row_ID, VendorID from dbo.Invoices

select NTILE(5) over (order by invoiceid) as Row_ID, VendorID from dbo.Invoices
select NTILE(5) over (partition by vendorid order by invoiceid) as Row_ID, VendorID from dbo.Invoices

--Q30 Analytic functions (FIRST_VALUE, LAST_VALUE, LEAD, LAG, PERCENT_RANK, CUME_DIST, PERCENTILE_CONT, PERCENTILE_DISC

select  s.SalesYear , s.SalesTotal  ,  sr.* , FIRST_VALUE(sr.RepFirstName + '' + sr.RepLastName)
 over ( partition by s.SalesYear   order by s.salesTotal desc ) HeightPerson ,

 Last_VALUE(sr.RepFirstName + '' + sr.RepLastName)
 over ( partition by s.SalesYear   order by s.salesTotal desc
 
  range between unbounded preceding and unbounded following
 ) LowesPerson
 from dbo.SalesRep sr 
 join dbo.Sales s
 on sr.RepID = s.RepID

 SELECT RepID, SalesYear, SalesTotal AS CurrentSales,
LAG(SalesTotal, 3, 0) OVER (PARTITION BY RepID ORDER BY SalesYear)
AS LastSales,
SalesTotal -
LAG(SalesTotal, 3, 0)
OVER (PARTITION BY REPID ORDER BY SalesYear) AS Change
FROM AP.dbo.Sales;


 SELECT RepID, SalesYear, SalesTotal AS CurrentSales,
lead(SalesTotal, 3, 0) OVER (PARTITION BY RepID ORDER BY SalesYear)
AS LastSales,
SalesTotal -
lead(SalesTotal, 3, 0)
OVER (PARTITION BY REPID ORDER BY SalesYear) AS Change
FROM AP.dbo.Sales;

SELECT SalesYear, RepID, SalesTotal,
PERCENT_RANK() OVER (PARTITION BY SalesYear ORDER BY SalesTotal)
AS Pet_Rank,  --   (rownumber position [yearwise] - 1) / ( totalrownumber [yearwise] -1 )
CUME_DIST() OVER (PARTITION BY SalesYear ORDER BY SalesTotal)
AS CwneDist, -- rownumber / total rownumber,
PERCENTILE_CONT(.5) WITHIN GROUP (ORDER BY SalesTotal)
OVER (PARTITION BY SalesYear  ) AS pereentileCont,
PERCENTILE_DISC(.5) WITHIN GROUP (ORDER BY SalesTotal)
OVER (PARTITION BY SalesYear  ) AS PereentileDise
FROM Sales;

--Q31. Create a 3NF database and tables by writing sql script as follows: Database Name: InventoryDB, Data File 
--Name: InventoryDB _Data_1, Log File Name: InventoryDB _Log_1, Location: default database file location, Size (data file: 25mb, log file: 2mb), 
--Maximum size (data file: 100mb, log file: 50mb), File growth (data file: 5%, log file: 1mb)

create database InventoryDB
 on primary
 (
   name = 'InventoryDB _Data_1',
   filename = N'C:\Program Files\Microsoft SQL Server\MSSQL15.SQLEXPRESS03\MSSQL\DATA\InventoryDB _Data_1.mdf',
   size= 2mb ,
   maxsize = 100mb,
   filegrowth = 5%
   )
   log on
   (
   name = 'InventoryDB _Log_1',
   filename = N'C:\Program Files\Microsoft SQL Server\MSSQL15.SQLEXPRESS03\MSSQL\DATA\InventoryDB _Data_1.ldf',
   size= 2mb ,
   maxsize = 50mb,
   filegrowth = 1mb
   )

--32.   Create a stored procedure by writing script to insert, update and delete records into a table that has foreign key. The procedure must have input & output parameter and return type.
--33.   Use transaction in the procedure.

create table category
  (
   id int identity primary key ,
   catName nvarchar(50)
   )
    insert into category(catName) values('drink')
   go

   create table product
   (
   id int identity primary key ,
   prodName nvarchar(50),
   catId int foreign key references category(id) on delete cascade
   )

   insert into product ( prodName , catId) values('rice',1)
   select * from dbo.product

   declare @a nvarchar(50) = 'pizza'
   declare @b int = 1;
   insert into product ( prodName , catId) values(@a,@b)
   go
   create proc myproduct @myId int ,  @a nvarchar(50) , @b int , @token nvarchar(2)
   as
   begin
      if @token = '88'
	  begin
	  insert into product ( prodName , catId) values(@a,@b) 
	  end
	  else if @token = '99'
	  begin
	   update product set prodName = @a , catId = @b where id =  @myId;
	  end
	  else
	  begin
	   delete from product where id =  @myId;
	  end
      
   end

   exec myproduct 4 , 'juice-pl-insert' , 1 , '99'
   select  * from dbo.product


 --Q.34 Create an encrypted View with binding a schema

CREATE VIEW dbo.vw_ProjectEmployeeCount
WITH ENCRYPTION, SCHEMABINDING
AS
SELECT p.ProjectName,
       d.DeptName,
       COUNT(DISTINCT e.EmpName) AS TotalEmployees
FROM dbo.EmployeeProject em
JOIN dbo.Employee e ON em.EmpID = e.EmpID
JOIN dbo.Department d ON e.DeptID = d.DeptID
JOIN dbo.Project p ON em.ProjectID = p.ProjectID
GROUP BY p.ProjectName, d.DeptName;



-- Encrypted View: vw_ProjectEmployees
CREATE VIEW dbo.vw_ProjectEmployees
WITH ENCRYPTION, SCHEMABINDING
AS
SELECT p.ProjectName,
       d.DeptName,
       e.EmpName
FROM dbo.EmployeeProject em
JOIN dbo.Employee e ON em.EmpID = e.EmpID
JOIN dbo.Department d ON e.DeptID = d.DeptID
JOIN dbo.Project p ON em.ProjectID = p.ProjectID;



-- Querying the views
SELECT * FROM vw_ProjectEmployees;

SELECT * FROM vw_ProjectEmployeeCount;



--35.   Create a –
--a.       scalar-valued function with input parameter.
--b.       table-valued function with input parameter.
--c.       multi-statement table-valued function with input parameter.
--scalar function  
CREATE FUNCTION dbo.fn_GetEmployeeFullName
(
    @EmpID INT
)
RETURNS NVARCHAR(50)
AS
BEGIN
    DECLARE @FullName NVARCHAR(50);

    SELECT @FullName = EmpName
    FROM dbo.Employee
    WHERE EmpID = @EmpID;

    RETURN @FullName;
END

SELECT * FROM dbo.fn_GetDeptEmployeesWithProjectCount(1);

--Table function 
CREATE FUNCTION dbo.fn_GetEmployeeProjects
(
    @EmpID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT p.ProjectName
    FROM EmployeeProject ep
    JOIN Project p ON ep.ProjectID = p.ProjectID
    WHERE ep.EmpID = @EmpID
)
--Multistatement function 
CREATE FUNCTION dbo.fn_GetDeptEmployeesWithProjectCount
(
    @DeptID INT
)
RETURNS @Result TABLE
(
    EmpID INT,
    EmpName NVARCHAR(50),
    ProjectCount INT
)
AS
BEGIN
    INSERT INTO @Result
    SELECT 
        e.EmpID,
        e.EmpName,
        COUNT(ep.ProjectID) AS ProjectCount
    FROM dbo.Employee e
    LEFT JOIN dbo.EmployeeProject ep ON e.EmpID = ep.EmpID
    WHERE e.DeptID = @DeptID
    GROUP BY e.EmpID, e.EmpName;

    RETURN;
END

--36.   Create an INSTEAD OF trigger to raise an error if any one tries to update or delete more one record at a time. Project (DDL & DML)

create trigger My_tigger on dbo.Customers after delete, update, insert
as
begin
declare @MyID int = 0;
declare @name nvarchar (20)='';
declare @Country nvarchar(50)='';
select @MyID=CustomerID,
       @name=Name,
	   @Country=Country from inserted;
update Customers set Country = upper (@Country) where CustomerID = @MyID
end


create table mytablecc(id int identity primary key , yourname nvarchar (50))
insert into dbo.mytablecc(yourname)values('jojo'),('messi')
select * from dbo.mytablecc
go
create trigger mytrigger_01 on mytablecc instead of insert , update , delete 
as
begin 
declare @yourname nvarchar (20) = '';
select @yourname = yourname from inserted;


--partial answer the questio 36
create table mytablkk(id int identity primary key , yourname varchar(20))

insert into mytablkk(yourname)values('fufu')

select * from dbo.mytablkk
go
alter trigger myisteda_trin on mytablkk instead of insert , update , delete
as
begin
     declare @yourname varchar(20) = '';
     select @yourname  = yourname from inserted;
	insert into mytablkk(yourname)values(@yourname+'**');
end

CREATE TABLE Fruits (
    FruitID INT identity (2001,1) PRIMARY KEY,
    Name VARCHAR(50),
    Color VARCHAR(30),
    Taste VARCHAR(30),
    Season VARCHAR(30)
);

CREATE TABLE Fruit_Log (
    LogID INT IDENTITY,
    Action NVARCHAR(10),
    FruitID INT,
    Name NVARCHAR(50),
    DateChanged DATETIME DEFAULT GETDATE()
);