---PROJECT
--1 Generate the details of only orders placed.
SELECT * FROM sales.salesorderdetail;
SELECT * FROM Production.product;
SELECT SSO.ProductID, SSO.OrderQty, PP.Name AS ORDERS_PLACED
FROM sales.salesorderdetail AS SSO
INNER JOIN Production.product AS PP
ON SSO.ProductID = PP.ProductID;

--2 Generate all vendors names whose on order Qty are < 100
SELECT * FROM Purchasing.vendor;
SELECT * FROM Purchasing.ProductVendor;
SELECT PV.BusinessentityID, PV.Name, PPV.OnorderQty AS NULL_ORDER
FROM Purchasing.vendor AS PV
LEFT JOIN Purchasing.ProductVendor AS PPV
ON PV.BusinessEntityID = PPV.BusinessEntityID
Where OnOrderQty < 100
GROUP BY PV.BusinessentityID, PV.Name, PPV.OnorderQty;

--3 Generate sales quota above 2000 
SELECT * FROM SALES.STORE;
SELECT * FROM SALES.SALESPERSON;
SELECT SSP.BusinessEntityID, SSP.SalesQuota AS SALES_QUOTA
FROM sales.store AS SS
RIGHT JOIN sales.SalesPerson AS SSP
ON SSP.BusinessEntityID = SS.BusinessEntityID
WHERE SalesQuota > 2000
GROUP BY SSP.BusinessEntityID, SSP.SalesQuota;

--4 List the value of orders as well as the store ID that are currently in process with status as '1'
SELECT * FROM Sales.SalesOrderHeader;
SELECT * FROM Sales.Customer;
SELECT SSO.CustomerID, SC.StoreID, SSO.Status AS ORDER_STATUS
FROM Sales.SalesOrderHeader AS SSO
RIGHT JOIN Sales.customer AS SC
ON SSO.CustomerID = SC.CustomerID
WHERE Status = '1';

--5 Find product where shopped quantity is greater than current stocklevel
SELECT * FROM Production.Product;
SELECT * FROM Sales.ShoppingCartItem;
SELECT PP.ProductID, PP.Name, PP.Safetystocklevel, SSC.Quantity AS PRODUCT_QUANTITY
FROM Production.product AS PP
INNER JOIN Sales.ShoppingCartItem AS SSC
ON PP.ProductID = SSC.ProductID
WHERE Quantity > Safetystocklevel;

--6 List employees shift categories 
SELECT * FROM HumanResources.EmployeeDepartmentHistory;
SELECT * FROM HumanResources.vEmployee;
SELECT * FROM HumanResources.Shift;
SELECT HEDH.BusinessEntityID, HE.FirstName, HE.Lastname, HS.Name AS Employee_details
From HumanResources.EmployeeDepartmentHistory AS  HEDH
LEFT JOIN HumanResources.vEmployee AS HE
ON HEDH.BusinessEntityID = HE.BusinessEntityID
LEFT JOIN HumanResources.Shift AS HS
ON HEDH.ShiftID = HS.ShiftID;

--7 Show all orders with customer's names, sorted by order amount desc
SELECT * FROM Person.Person;
SELECT * FROM Sales.Customer;
SELECT * FROM Sales.SalesOrderHeadeR;
SELECT PP.BusinessentityID, PP.Firstname, PP.Lastname, SSO.SalesOrderID, SSO.Totaldue AS CUSTOMERS_ORDER
From Person.Person AS PP
LEFT JOIN Sales.Customer AS SC
ON PP.BusinessentityID = SC.PersonID
INNER JOIN Sales.SalesOrderHeadeR AS SSO
ON SC.CustomerID = SSO.CustomerID
ORDER BY CUSTOMERS_ORDER DESC;

--8 LIst  all employees and their jobtitle
SELECT * FROM HumanResources.Employee;
SELECT * FROM HumanResources.JobCandidate;
SELECT HE.BusinessEntityID, HE.Jobtitle AS EMPLOYESS_DETAILS
FROM HumanResources.Employee AS HE
LEFT JOIN HumanResources.JobCandidate AS HJ
ON HE.BusinessEntityID = HJ.BusinessEntityID;

--9 List product vendor's name as well as their customer's First and last name.
SELECT * FROM Purchasing.vendor;
SELECT * FROM Person.Person;
SELECT PP.Firstname, PP.LastName, PV.Name AS CUSTOMER_INFO
FROM Purchasing.vendor AS PV
JOIN Person.Person AS PP
ON PV.BusinessEntityID = PP.BusinessEntityID;

--10 Find number of employee that are female
--INNER QUERY
SELECT * FROM HumanResources.Employee;
SELECT *
FROM HumanResources.Employee
WHERE Gender ='F';
--OUTER QUERY
SELECT Gender, COUNT (Gender) AS GENDER_COUNT
FROM (SELECT *
FROM HumanResources.Employee
WHERE Gender ='F') AS GENDER_TABLE
GROUP BY Gender;

--11 List the department name with Marketing
SELECT * FROM  HumanResources.Department;
--INNER QUERY
SELECT *
FROM HumanResources.Department
WHERE Name = 'Marketing';
--OUTER QUERY
SELECT Name, COUNT(Name) AS NAME_COUNT
FROM (SELECT *
FROM HumanResources.Department
WHERE Name = 'Marketing') AS NAME_TABLE
GROUP BY Name;

--Find hightest order quantity and prices of product
SELECT * FROM sales.salesorderdetail;
SELECT MAX(Unitprice) AS MAX_PRICE
FROM sales.salesorderdetail
WHERE UnitPrice >= 3578.27;
--OUTER QUERY
SELECT OrderQty, Unitprice
FROM sales.salesorderdetail
WHERE UnitPrice = (SELECT MAX(Unitprice) AS MAX_PRICE
FROM sales.salesorderdetail
WHERE UnitPrice >= 3578.27)

--12 Get all product named "lock" price abount their category average
SELECT * FROM Production.Product;
--INNER QUERY
SELECT AVG(Listprice) AS AVERAGE_PRICE
FROM Production.Product
WHERE Name = 'Lock';
--OUTER QUERY
SELECT NAME, Listprice
FROM Production.Product
WHERE ListPrice = (SELECT AVG(Listprice) AS AVERAGE_PRICE
FROM Production.Product 
WHERE Name = 'Lock')

--13 Find product that has not be sold
--INNER QUERY
SELECT * FROM Production.product;
SELECT ProductID
from sales.salesorderdetail
--OUTER QUERY
SELECT ProductID, Name
From Production.product
WHERE ProductID NOT IN (SELECT ProductID
from sales.salesorderdetail)

--14 Total number Employee who joined the Manufacturing Group and the date joing
SELECT * FROM  HumanResources.Department;
--INNER QUERY
SELECT *
FROM HumanResources.Department
WHERE GroupName = 'Manufacturing';
--OUTER QUERY
SELECT Groupname, COUNT(GroupName) AS TOTAL_COUNT
FROM (SELECT *
FROM HumanResources.Department
WHERE GroupName = 'Manufacturing') AS TOTAL_TABLE
GROUP BY Groupname;

--15 Count all customer who are from England provine
SELECT * FROM Sales.vIndividualCustomer;
--inner query
SELECT *
FROM Sales.vIndividualCustomer
WHERE StateProvinceName = 'England';
--outer query
SELECT Stateprovincename, COUNT(Stateprovincename)AS Total_Province
FROM (SELECT *
FROM Sales.vIndividualCustomer
WHERE StateProvinceName = 'England') AS Table_province
GROUP BY Stateprovincename;







