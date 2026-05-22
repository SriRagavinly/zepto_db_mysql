use db_project;

create database db_project;

use db_project;
-- counting rows
select count(*) from zepto_v2;

-- selecting 10 rows
select * from zepto_v2
limit 10;

-- table discription
describe zepto_v2;

-- setting primary key
alter table zepto_v2
add product_id serial FIRST,
add primary key  (product_id);

-- column renaming

ALTER TABLE zepto_v2 RENAME COLUMN Category TO Categorys;
ALTER TABLE zepto_v2 RENAME COLUMN product_id TO Product_ID;
ALTER TABLE zepto_v2 RENAME COLUMN name TO Name;
ALTER TABLE zepto_v2 RENAME COLUMN mrp TO MRP;
ALTER TABLE zepto_v2 RENAME COLUMN discountPercent TO Discount_Percent;
ALTER TABLE zepto_v2 RENAME COLUMN availableQuantity TO Available_Quantity;
ALTER TABLE zepto_v2 RENAME COLUMN discountedSellingPrice TO Discounted_Selling_Price;
ALTER TABLE zepto_v2 RENAME COLUMN weightInGms TO Weight_In_Gms;
ALTER TABLE zepto_v2 RENAME COLUMN outOfStock TO Out_Of_Stock;
ALTER TABLE zepto_v2 RENAME COLUMN quantity TO Quantity;

-- selecting null values
SELECT * FROM zepto_v2
WHERE name is null or Categorys is null or MRP is null or Discount_Percent is null 
or Available_Quantity is null or Discounted_Selling_Price is null or 
Weight_In_Gms is null or Out_Of_Stock is null or Quantity is null;

-- categorys types
select distinct Categorys
FROM zepto_v2
ORDER BY Categorys;

-- in stock and out of stock
SELECT Out_OF_Stock, COUNT(Product_ID) as count_of_stock FROM zepto_v2
GROUP BY Out_Of_Stock;

-- count of product
SELECT Name, COUNT(Product_ID) as Count_of_Product
FROM zepto_v2
GROUP BY Name
HAVING COUNT(Product_ID)>1
ORDER BY COUNT(Product_ID) DESC;

-- cleaning data
SELECT * FROM zepto_v2
WHERE MRP=0 OR Discounted_Selling_Price=0;
-- doubt?
-- DELETE FROM zepto_v2
-- WHERE MRP=0;

-- UPDATE zepto_v2
-- SET MRP = MRP/100.0,
-- Discounted_Selling_Price = Discounted_Selling_Price/100.0;

SELECT MRP, Discounted_Selling_Price FROM zepto_v2;

-- Q1
SELECT DISTINCT Name, MRP, Discount_Percent
FROM zepto_v2
ORDER BY Discount_Percent DESC
LIMIT 10;

-- Q2
SELECT DISTINCT Name, MRP
FROM zepto_v2
WHERE Out_OF_Stock = TRUE AND MRP>2500
ORDER BY MRP DESC;

-- Q3
SELECT Categorys, SUM(Discounted_Selling_Price * Available_Quantity) AS Total_Revenue
FROM zepto_v2
GROUP BY Categorys
ORDER BY Total_Revenue;

-- Q4
SELECT DISTINCT Name, MRP, Discount_Percent
FROM zepto_v2
WHERE MRP>500 AND Discount_Percent<10
ORDER BY MRP DESC, Discount_Percent DESC;

-- Q5
SELECT Categorys,
AVG(Discount_Percent) AS Avg_Discount
FROM zepto_v2
GROUP BY Categorys
ORDER BY Avg_Discount DESC
LIMIT 5;

-- Q6
SELECT DISTINCT Name, Weight_In_Gms, Discounted_Selling_Price,
ROUND(Discounted_Selling_Price/Weight_In_Gms,2) AS Price_Per_Gram
FROM zepto_v2
WHERE Weight_In_Gms >= 100
ORDER BY Price_Per_Gram;

-- Q7
SELECT DISTINCT Name, Weight_In_Gms,
CASE WHEN Weight_In_Gms < 1000 THEN 'LOW'
	 WHEN Weight_In_Gms < 5000 THEN 'MEDIUM'
     ELSE 'BULK'
     END AS Weight_Category
FROM zepto_v2;

-- Q8
SELECT Categorys,
SUM(Weight_In_Gms * Available_Quantity) AS Total_Weight
FROM zepto_v2
GROUP BY Categorys
ORDER BY Total_Weight;