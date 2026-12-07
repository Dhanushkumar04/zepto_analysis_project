drop table if exists zepto;

create table zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);

--Data Exploration--
--count of rows

SELECT COUNT(*) FROM zepto;

--Extract sample data

SELECT * FROM zepto
LIMIT 10;

--NULL values

SELECT * FROM zepto
WHERE name IS NULL 
OR
category IS NULL
OR
mrp IS NULL
OR
discountPercent IS NULL
OR
discountedSellingPrice IS NULL
OR
weightInGms IS NULL
OR
availableQuantity IS NULL
OR
outOfStock IS NULL
OR
quantity IS NULL;

--Different product category

SELECT DISTINCT category
FROM zepto
ORDER BY category;

--Products in stock vs out of stock

SELECT outOfStock, COUNT(sku_id)
FROM zepto
GROUP BY outOfStock;

--Product names present multiple times

SELECT name, COUNT(sku_id)
FROM zepto
GROUP BY name
HAVING COUNT(sku_id)>1
ORDER BY COUNT(sku_id) DESC;

--Data cleaning
--Products with price=0

SELECT * FROM zepto
WHERE mrp=0 or discountedSellingPrice=0;

DELETE FROM zepto 
WHERE mrp=0;

--Convert paise to rupees
UPDATE zepto
SET mrp=mrp/100.0,
discountedSellingPrice=discountedSellingPrice/100.0;

SELECT mrp,discountedSellingPrice FROM zepto;

--Find top 10 best-value products based on discount percentage.

SELECT DISTINCT name, mrp, discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;

--What are the products with high MRP but out of stock

SELECT DISTINCT name, mrp
FROM zepto
WHERE outOfStock=TRUE and mrp>300
ORDER BY mrp DESC;

--Calculate Estimated Revenue for each category

SELECT category, SUM(discountedSellingPrice) as total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue;

--Find all products where MRP is greater than Rs.500 and discount is less than 10%.

SELECT DISTINCT name, mrp, discountPercent
FROM zepto
WHERE mrp>500 AND discountPercent<10
ORDER BY mrp DESC, discountPercent DESC;

--Identify top 5 categories offering the highest average discount percentage.

SELECT category, ROUND(AVG(discountPercent),2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC;

--Find the price per gram for products above 100g and sort by best value.

SELECT DISTINCT name, weightInGms, discountedSellingPrice, 
ROUND(discountedSellingPrice/weightInGms,2) AS price_per_gram
FROM zepto
WHERE weightInGms>100
ORDER BY price_per_gram;

--Group the products into categories like low, medium, bulk.

SELECT DISTINCT name, weightInGms,
CASE WHEN weightInGms < 1000 THEN 'Low'
	WHEN weightInGms < 5000 THEN 'Medium'
	ELSE 'Bulk'
	END AS weight_category
FROM zepto;

--What is the total Inventory weight Per Category

SELECT category, SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;

