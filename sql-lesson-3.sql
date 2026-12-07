-- ============================================
-- Session: SQL Lesson 3
-- Created with Simulsphere Academy SQL Playground
-- Exported: 2026-12-07
-- ============================================

-- Datasets used (tables in the session):
--   departments(id, name, location)
--   employees(id, name, department_id, salary, hire_date, manager_id)
--   customers(id, name, country)
--   products(id, name, category, price)
--   orders(id, customer_id, product_id, quantity, order_date)

-- Dataset added: table Customers_2

-- Dataset added: table Employees_2

-- Dataset added: table OrderItems

-- Dataset added: table Orders_2

-- Dataset added: table Products_2

-- Query 1
SELECT * FROM "Products_2" LIMIT 20;

-- Query 2
--primary key
-- column that has a unique identifier
ALTER TABLE Products_2 ALTER COLUMN ProductID INT NOT NULL; 
ALTER TABLE Customers_2 ALTER COLUMN CustomerID INT NOT NULL;
ALTER TABLE Employees_2 ALTER COLUMN EmployeeID INT NOT NULL;
ALTER TABLE Orders_2 ALTER COLUMN OrderID INT NOT NULL;
ALTER TABLE OrderItems ALTER COLUMN OrderItemID INT NOT NULL;

-- Query 3
ALTER TABLE Customers_2 ADD CONSTRAINT PK_Customers_2 PRIMARY KEY (CustomerID);

-- Query 4
ALTER TABLE Employees_2 ADD CONSTRAINT PK_Employees_2 PRIMARY KEY (EmployeeID);

-- Query 5
ALTER TABLE Orders_2 ADD CONSTRAINT PK_Orders_2 PRIMARY KEY (OrderID);

-- Query 6
ALTER TABLE OrderItems ADD CONSTRAINT PK_OrderItems PRIMARY KEY (OrderItemID);

-- Query 7
SELECT * FROM Customers_2;

-- Query 8
SELECT p.CustomerName, p.City, p.Country FROM Customers_2 AS p;

-- Query 9
SELECT j.Customername, s.OrderDate, s.TotalAmount from Customers_2 as j
Left JOIN Orders_2 as s;

-- Query 10
SELECT j.Customername, s.OrderDate, s.TotalAmount from Customers_2 as j
Left JOIN Orders_2 as s ON j.CustomerID = s.OrderID;

-- Query 11
select c.EmployeeName, g.productname, g.unitprice from Employees_2 as c
Full outer join Products_2 as g
on c.EmployeeID=g.ProductID;

-- Query 12
--simple case statement
Select productname, stockquantity,
Case
When StockQuantity = 0 then N'out of stock'
When StockQuantity < 10 then N'low stock'
when StockQuantity <30 then N' Restock soon'
Else N'Available'
End as stockstatus 
From Products_2;

-- Dataset added: table Customers

-- Dataset added: table Employees

-- Dataset added: table OrderItems

-- Dataset added: table Orders

-- Dataset added: table Products

-- Query 13
SELECT * FROM "Products" LIMIT 20;

-- Query 14
ALTER TABLE Products ALTER COLUMN ProductID INT NOT NULL; 
ALTER TABLE Customers ALTER COLUMN CustomerID INT NOT NULL;
ALTER TABLE Employees ALTER COLUMN EmployeeID INT NOT NULL;
ALTER TABLE Orders ALTER COLUMN OrderID INT NOT NULL;
ALTER TABLE OrderItems ALTER COLUMN OrderItemID INT NOT NULL;

-- Query 15
ALTER TABLE Products ADD CONSTRAINT PK_Products PRIMARY KEY (ProductID);
ALTER TABLE Customers ADD CONSTRAINT PK_Customers PRIMARY KEY (CustomerID);
ALTER TABLE Employees ADD CONSTRAINT PK_Employees PRIMARY KEY (EmployeeID);
ALTER TABLE Orders ADD CONSTRAINT PK_Orders PRIMARY KEY (OrderID);
ALTER TABLE OrderItems ADD CONSTRAINT PK_OrderItems PRIMARY KEY (OrderItemID);

-- Query 16
SELECT * FROM Customers;

-- Query 17
SELECT j.Customername, s.OrderDate, s.TotalAmount from Customers as j
Left JOIN Orders as s ON j.CustomerID=s.OrderID;

-- Query 18
SELECT * FROM CUSTOMERS AS K 
FULL OUTER JOIN PRODUCTS S
ON K.CUSTOMERID = S.PRODUCTID;

-- Query 19
SELECT K.CUSTOMERNAME, S.PRODUCTNAME FROM CUSTOMERS AS K 
FULL OUTER JOIN PRODUCTS S
ON K.CUSTOMERID = S.PRODUCTID;

-- Query 20
SELECT * FROM CUSTOMERS;

-- Query 21
SELECT DISTINCT COUNTRY FROM Customers;

-- Query 22
SELECT DISTINCT CITY FROM Customers;

-- Query 23
SELECT * FROM PRODUCTS;

-- Query 24
SELECT UNITPRICE * STOCKQUANTITY AS STOCKVALUE FROM PRODUCTS;

-- Query 25
SELECT PRODUCTNAME, UNITPRICE * STOCKQUANTITY AS STOCKVALUE FROM PRODUCTS;

-- Query 26
SELECT PRODUCTNAME, UNITPRICE, STOCKQUANTITY, UNITPRICE * STOCKQUANTITY AS STOCKVALUE FROM PRODUCTS;

-- Query 27
SELECT PRODUCTNAME, STOCKQUANTITY, UNITPRICE AS STOCKVALUE FROM PRODUCTS;

-- Query 28
SELECT * FROM ORDERS;

-- Query 29
SELECT * FROM ORDERITEMS;

-- Query 30
SELECT ProductID, UNITPRICE/Quantity FROM OrderItems;

-- Query 31
SELECT ProductID, UNITPRICE/Quantity AS TOTALPURCHASE FROM OrderItems;

-- Query 32
SELECT ProductID, UNITPRICE*Quantity AS TOTALPURCHASE FROM OrderItems;

-- Query 33
SELECT * FROM CUSTOMERS
WHERE COUNTRY = 'NIGERIA';

-- Query 34
SELECT * FROM CUSTOMERS
WHERE COUNTRY = 'Nigeria';

-- Query 35
Select * from customers
where country = 'Ghana';

-- Query 36
select * from customers 
where city = 'Abuja' AND 'Lagos';

-- Query 37
select * from customers 
where city = 'Abuja' AND city = 'Lagos';

-- Query 38
select * from customers 
where city = 'Abuja' or city = 'Lagos';

-- Query 39
Select * from customers
where city = 'Birmigham' or 'Manchester';

-- Query 40
Select * from customers
where city = 'Birmigham' or city = 'Manchester';

-- Query 41
SELECT * FROM CUSTOMERS 
WHERE EMAIL IS NULL;

-- Query 42
SELECT * FROM CUSTOMERS 
WHERE EMAIL IS NOT NULL;

-- Query 43
SELECT * FROM CUSTOMERS 
WHERE city in ('Abuja','Lagos','Kano');

-- Query 44
select * from customers
where country IN('Nigeria', 'Ghana', 'India');

-- Query 45
SELECT * FROM CUSTOMERS 
WHERE city not in ('Abuja','Lagos','Kano');

-- Query 46
select * from customers
where country NOT IN('Nigeria', 'Ghana', 'India');

-- Query 47
SELECT * FROM ORDERS;

-- Query 48
SELECT * FROM Orders
WHERE TOTALAMOUNT BETWEEN 3000 AND 5000;

-- Query 49
SELECT * FROM Orders
WHERE TOTALAMOUNT BETWEEN 500 AND 2000;

-- Query 50
SELECT * FROM ORDERS 
WHERE ORDERDATE BETWEEN '2025-06-01' AND '2025-06-30';

-- Query 51
SELECT * FROM ORDERS 
WHERE ORDERDATE BETWEEN '2025-07-01' AND '2025-067-30';

-- Query 52
SELECT * FROM ORDERS 
WHERE ORDERDATE BETWEEN '2025-07-01' AND '2025-07-30';

-- Query 53
select * from customers 
where customername like 'A%';

-- Query 54
select * from customers 
where customername like 'C%';

-- Query 55
select * from customers 
where customername like '%C';

-- Query 56
select * from customers 
where customername like '%A';

-- Query 57
select * from customers 
where customername like '%SON%';

-- Query 58
select * from customers 
where customername like '%OO%';

-- Query 59
SELECT *, 
CASE COUNTRY 
WHEN 'NIGERIA' THEN 'LOCAL' 
ELSE 'FOREIGN'
END 
FROM CUSTOMERS;

-- Query 60
select *,
case country 
when 'Nigeria' then 'Obi' 
when 'ghana' then 'too much egg'
when 'canada' then 'pr'
else 'japa'
end
from customers;

-- Query 61
SELECT * FROM CUSTOMERS;

-- Query 62
SELECT * FROM ORDERS;

-- Query 63
SELECT * FROM ORDERS;

-- Dataset added: table Customers

-- Dataset added: table Employees

-- Dataset added: table OrderItems

-- Dataset added: table Orders

-- Dataset added: table Products

-- Query 64
SELECT * FROM "Products" LIMIT 20;
