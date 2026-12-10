/*Create a Database SalesDB*/
CREATE Database SalesDataBase1;

/*Opening the SalesDB database*/
USE SalesDataBase1; 

/*Create Customer tables in the SalesDB*/
CREATE table Customers (
CustomerID varchar(15) primary key,
CustomerName varchar(25)
);

/*insert values in a Customer tables in the SalesDB*/
INSERT into Customers values
('CG-12520', 'Claire Gute'),
('WG-45983', 'Henry Stalin'),
('DV-13045', 'Darrin Van Huff'),
('SO-20335', 'Sean ODonnell'),
('BH-11710', 'Brosina Hoffman'),
('AA-10480', 'Andrew Allen'),
('IM-15070', 'Irene Maddox'),
('HP-14815', 'Harold Pawlan'),
('PK-19075', 'Pete Kriz'),
('AG-10270', 'Alejandro Grove'),
('ZD-21925', 'Zuschuss Donatelli'),
('KB-16585', 'Ken Black'),
('SF-20065', 'Sandra Flanagan'),
('EB-13870', 'Emily Burns'),
('RV-8346', 'Matt Damon');

/*Create Orders tables in the SalesDB*/
CREATE table Orders (
OrderID varchar(20) primary key,
OrderDate date);

/*insert values in a Orders tables in the SalesDB*/
INSERT INTO Orders values 
('CA-2016-152156',	CONVERT(date, '08-11-2016', 105)),
('CA-2016-138688',	CONVERT(date, '12-06-2016',105)),
('US-2015-108966',	CONVERT(date, '11-01-2019',105)),
('CA-2014-115812',	CONVERT(date,'09-05-2019',105)),
('CA-2016-114412',	CONVERT(date,'15-04-2016',105)),
('CA-2016-161389',	CONVERT(date,'05-12-2016',105)),
('US-2015-118983',	CONVERT(date,'22-11-2018',105)),
('CA-2014-105893',	CONVERT(date,'11-11-2018',105)),
('CA-2014-167164',	CONVERT(date,'13-05-2018',105)),
('CA-2014-143336',	CONVERT(date,'27-08-2018',105)),
('CA-2014-143452',	CONVERT(date,'20-02-2019',105)),
('CA-2016-137330',	CONVERT(date,'09-12-2018',105)),
('US-2016-137330',	CONVERT(date,'20-12-2016',105)),
('US-2016-156909',	CONVERT(date,'16-07-2018',105)),
('CA-2015-106320',	CONVERT(date,'25-04-2019',105));

/*Create Products tables in the SalesDB*/
CREATE table Products (
ProductID varchar(20) primary key,
Category varchar(30),
SubCategory varchar(20),
ProductName varchar(100)
);

/*insert values in a Products tables in the SalesDB*/
INSERT INTO Products values
('FUR-BO-10001798',	'Furniture',	'Bookcases',	'Bush Somerset Collection Bookcase'),
('FUR-CH-10000454',	'Furniture',	'Chairs',	'Hon Deluxe Fabric Upholstered Stacking Chairs, Rounded Back'),
('OFF-LA-10000240',	'Office Supplies',	'Labels',	'Self-Adhesive Address Labels for Typewriters by Universal'),
('FUR-TA-10000577',	'Furniture',	'Tables',	'Bretford CR4500 Series Slim Rectangular Table'),
('FUR-FU-10001487',	'Furniture',	'Furnishings',	'Eldon Expressions Wood and Plastic Desk Accessories Cherry Wood'),
('TEC-PH-10002275',	'Technology',	'Phones',	'Mitel 5320 IP Phone VoIP phone'),
('OFF-BI-10002215',	'Office Supplies', 'Binders', 'Wilson Jones Hanging View Binder, White, 1'),
('OFF-AP-10001492',	'Office Supplies',	'Appliances',	'Acco Six-Outlet Power Strip, 4 Cord Length'),
('FUR-CH-10002774',	'Furniture',	'Chairs',	'Global Deluxe Stacking Chair, Gray'),
('TEC-AC-10003027',	'Technology',	'Accessories',	'Imation 8GB Mini TravelDrive USB 2.0 Flash Drive'),
('FUR-BO-10004834',	'Furniture', 'Bookcases',	'Riverside Palais Royal Lawyers Bookcase, Royale Cherry Finish'),
('FUR-FU-10004848',	'Furniture', 'Furnishings',	'Howard Miller 13-3/4" Diameter Brushed Chrome Round Wall Clock'),
('OFF-EN-10001509',	'Office Supplies', 'Envelopes',	'Poly String Tie Envelopes'),
('OFF-AR-10004042',	'Office Supplies','Art'	,'BOSTON Model 1800 Electric Pencil Sharpeners Putty/Woodgrain');

/*Create Regions  tables in the SalesDB*/
CREATE table Regions (
PlaceID int primary key, 
City varchar(20),
State varchar(20)
);

/*insert values in a Regions tables in the SalesDB*/
INSERT INTO Regions values 
(1,	'Henderson',	'Kentucky'),
(2,	'Los Angeles',	'California'),
(3,	'Los Angeles',	'California'),
(4,	'Concord',	'North Carolina'),
(5,	'Seattle',	'Washington'),
(6,	'Fort Worth',	'Texas'),
(7,	'Madison',	'Wisconsin'),
(8,	'West Jordan',	'Utah'),
(9,	'San Francisco',	'California'),
(10,	'Fremont',	'Nebraska'),
(11,	'Fremont',	'Nebraska'),
(12,	'Philadelphia',	'Pennsylvania'),
(13,	'Orem',	'Utah'),
(14,	'Los Angeles',	'california'),
(15,	'Philadelphia','Pennsylvania');

/*Create Sales  tables in the SalesDB*/
CREATE table Sales(
OrderID varchar(20) foreign key references Orders(OrderID),
CustomerID varchar(15) foreign key references Customers(CustomerID),
PlaceID int foreign key references Regions(PlaceID),
SalesID int primary key,
ProductID varchar(20) foreign key references Products(ProductID),
Sales int,
Quantity int,
Discount float, 
Cost int);

INSERT INTO Orders (OrderID, OrderDate) VALUES
('CA-2017-114412', '2016-04-15'),
('US-2017-156909', '2018-07-16');

/*insert values in a Sales tables in the SalesDB*/
INSERT into Sales values 
('CA-2016-152156',	'CG-12520',	1,	1,'FUR-BO-10001798',	1222610,	200,	0,	  120000),
('CA-2016-138688',	'WG-45983',	2,	2,'FUR-CH-10000454',    1731000,	389,	0,	  170000),
('US-2015-108966',	'DV-13045',	3,	3,'OFF-LA-10000240',	986520,	    422,	0,	  92000),
('CA-2014-115812',	'SO-20335',	4,	4,'FUR-TA-10000577',	957000,	    501,	0.45, 90000),
('CA-2017-114412',	'BH-11710',	5,	5,'FUR-FU-10001487',	2236820,	290,	0.20, 215000),
('CA-2016-161389',	'AA-10480',	6,	6,'TEC-PH-10002275',	4886000,	720,	0,	  485000),
('US-2015-118983',	'IM-15070',	7,	7,'OFF-BI-10002215',	7282020,	450,	0,	  728202),
('CA-2014-105893',	'HP-14815',	8,	8,'OFF-AP-10001492',  	9071520,    650,	0.20, 890000),
('CA-2014-167164',	'PK-19075',	9,	9,'FUR-CH-10002774',	1805040,    320,	0.20, 170000),
('CA-2014-143336',	'AG-10270',	10, 10,	'FUR-TA-10000577',	1149000,	560,	0,	  108900),
('CA-2014-143452',	'ZD-21925',	11, 11,'TEC-AC-10003027',	1706840,	900,	0.20, 150000),
('CA-2016-137330',	'KB-16585',	12, 12,'FUR-BO-10004834',	9114240,	410,	0.20, 908500),
('US-2016-137330',	'SF-20065',	13, 13,	'FUR-FU-10004848',	1555200,	305,	0.20, 140000),
('US-2017-156909',	'EB-13870',	14, 14, 'OFF-EN-10001509', 4079760,	310,	0.20, 400976),
('CA-2015-106320',	'RV-8346',	15,	15, 'OFF-AR-10004042',	6881000,	540,	0.50, 680100);

Select* from Customers;
Select* from Orders;
Select* from Regions;
Select* from Sales;
Select* from Products;

/*Adding a Profit column in a Sales table*/
ALTER table Sales ADD Profit int;
UPDATE Sales Set Profit = sales - cost;

/*Total sales per product*/
SELECT SUM(Sales) AS Total_Sales, ProductID FROM Sales
  GROUP BY ProductID
  ORDER BY ProductID; 

/*Total profit per state*/
SELECT SUM(Profit) AS Total_Profit, State
FROM Sales, Regions
WHERE Sales.PlaceID = Regions.PlaceID
GROUP BY State;

/*Total sales by state*/
SELECT SUM(Sales) AS Total_Sales, State
FROM Sales, Regions
WHERE Sales.PlaceID = Regions.PlaceID
GROUP BY State;

/*•	Sales by category.*/
SELECT SUM(Sales) As Saless, Category
FROM Sales, Products
WHERE Sales.ProductID = Products.ProductID
GROUP BY category;

/*Total units sold per product.*/
SELECT SUM(Quantity) as Totalunits_Sold, ProductID
FROM Sales
GROUP BY ProductID;

/*Display the Product ID, Product Name and Sales for the product that has the highest Profit*/
SELECT TOP 1 Products.ProductID, ProductName, SUM(Sales) as Sales
FROM Products, Sales
Where products.ProductID = sales.ProductID
GROUP BY Products.ProductID, ProductName
ORDER BY Sales desc;

/*Fetch all Sales records that registered a profit more than 1,500,000*/
SELECT * FROM Sales
WHERE Profit > 1500000;

/*Show all products that belong to the Furniture category*/
SELECT * FROM Products
WHERE Category = 'Furniture';

/*Display the Sale ID, Product ID, Product Name and the Sales for the products that have the letters ‘LU’ anywhere in the product name*/
SELECT SalesID, Sales.ProductID, ProductName, Sales
FROM Sales, Products
WHERE Sales.ProductID = Products.ProductID
and ProductName like '%LU%';

/*Given any Product ID, remove the product from the Products table.*/
delete from Sales where productid = 'FUR-BO-10001798';
delete from products where productid = 'FUR-BO-10001798';

/*Change the product name ‘Global Deluxe Stacking Chair, Gray’ in the products table to ‘Coffee Table Deluxe'*/
Update Products SET ProductName = 'Coffee Table Deluxe'
WHERE ProductName = 'Global Deluxe Stacking Chair, Gray';

/* Change the name of the column ‘State’ in the Regions table to ‘Region’*/
exec  sp_rename 'regions.state', 'region';