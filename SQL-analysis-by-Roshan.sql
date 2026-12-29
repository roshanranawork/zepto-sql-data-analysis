SELECT * FROM zepto ;

-- Data Exploration --

-- Count Rows --

SELECT COUNT(*) FROM zepto ; 

-- Sample Data --

SELECT * FROM zepto 
LIMIT 10 ; 

-- Null Values --
SELECT * FROM zepto
WHERE name IS NULL
OR
category IS NULL
OR
mrp IS NULL
OR
discountpercent IS NULL
OR
availablequantity IS NULL 
OR 
weightingms IS NULL 
OR 
outofstock IS NULL 
OR 
quantity IS null ; 

-- Different product Category --
SELECT DISTINCT category FROM zepto ; 

-- product instock vs outofstock --
SELECT outofstock, COUNT(sku_id) FROM zepto
GROUP BY outofstock ;


-- Product Name present multiple times -- 
SELECT name,count(sku_id) FROM zepto
GROUP BY name
HAVING COUNT(sku_id) > 1 
ORDER BY COUNT(sku_id) DESC ;

-- Data Cleaning -- 


-- Product price = 0
SELECT * FROM zepto 
WHERE mrp = 0 OR discountedsellingprice = 0 ;

DELETE FROM zepto 
WHERE mrp = 0 ;


-- convert pasie to Rupees -- 
UPDATE zepto
SET mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0 ;

-- Check For Values --  

SELECT mrp,discountedsellingprice FROM zepto ;

-- Q1. Find the top 10 best-value products based on the discount percentage.
SELECT name,mrp,discountpercent 
FROM zepto
ORDER BY discountpercent DESC 
LIMIT 10 ; 

-- Q2. What are the Products with High MRP but Out of Stock.
SELECT DISTINCT name,mrp,outofstock 
FROM zepto 
WHERE outofstock = True AND mrp > 300 
ORDER BY mrp DESC ;

-- Q3. Calculate Estimated Revenue for each category
SELECT category,
SUM(discountedsellingprice * availablequantity) as Total_Revenue 
FROM zepto
GROUP BY category 
ORDER BY Total_Revenue ; 

-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
SELECT DISTINCT name, mrp, discountpercent  
FROM zepto
WHERE mrp >=500 AND discountpercent < 10 
ORDER BY mrp desc,discountpercent desc ;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT DISTINCT category, 
ROUND(avg(discountpercent),2) as high_discount
FROM zepto
GROUP BY category
ORDER BY high_discount desc
LIMIT 5 ;

-- Q6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name,weightingms,discountedsellingprice,
ROUND(discountedsellingprice/weightingms,2) AS price_per_gram
FROM zepto
WHERE weightingms >= 100 
ORDER BY price_per_gram desc ;

-- Q7. Group the products into categories like Low, Medium, Bulk.
Select DISTINCT name,weightingms,
CASE 
WHEN weightingms < 1000 then 'LOW'
WHEN weightingms < 5000 then 'Medium'
ELSE 'Bulk'
END AS weight_category 
FROM zepto 
-- Q8. What is the Total Inventory Weight Per Category
SELECT category,
SUM(weightingms * availablequantity) as Total_weight
from zepto
GROUP BY category 
ORDER BY Total_weight ;









