DROP TABLE IF EXISTS zepto;

CREATE TABLE zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQauntity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);

SELECT COUNT(*) FROM zepto;
SELECT * FROM zepto LIMIT 10;

-- DATA EXPLORIATION

-- FINDING THE NULL VALUE IN TABLE
SELECT * FROM zepto
WHERE category IS NULL
OR
name IS NULL
OR
mrp IS NULL
OR
discountPercent IS NULL
OR
availableQauntity IS NULL
OR
discountedSellingPrice IS NULL
OR
weightInGms IS NULL
OR
outOfStock IS NULL
OR
quantity IS NULL;

--DIFFERENT PRODUCT CATEGORIES
SELECT DISTINCT(category) FROM zepto
ORDER BY category;

--PRODUCT IN STOCK VS PRODUCTS NOT IN STOCK
SELECT outOfStock, COUNT(sku_id) FROM zepto
GROUP BY outOfStock;

-- PRODUCT NAME PRESENT MULTIPLER TIMES
SELECT name,count(sku_id) as "Number of Times" FROM zepto
GROUP BY name
HAVING count(sku_id)>1
ORDER BY count(sku_id) DESC;


-- DATA CLEANING

-- PRODUCT WITH PRICE 0
SELECT * FROM zepto
WHERE mrp = 0 OR discountedSellingPrice = 0;

-- DELETE THE PRODUCT WITH PRICE 0
DELETE FROM zepto 
WHERE mrp = 0 OR discountedSellingPrice = 0;

-- CONVERTING PRICE(PAISE) TO PRICE(RUPEES)
UPDATE zepto
SET mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;

SELECT mrp,discountedSellingPrice FROM zepto LIMIT 10;

-- BUSINESS INSIGHTS

-- 1). FIND THE TOP 10 BEST-VALUE PRODUCTS BASED ON THE DISCOUNT PERCENTAGE
SELECT DISTINCT name, mrp, discountPercent FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;

-- 2). WHAT ARE THE PRODUCTS WITH HIGH MRP BUt OUT OF STOCK
SELECT DISTINCT name, mrp FROM zepto
WHERE outOfStock = TRUE and mrp >300
ORDER BY mrp DESC;

-- 3). CALCULATE ESTIMATED REVENUE FOR EACH CATEGORY
SELECT DISTINCT category, SUM(discountedSellingPrice * availableQauntity) AS Total_Revenue FROM zepto
GROUP BY category
ORDER BY Total_Revenue;

--4). FIND ALL PRODUCTS WHERE MRP IS GREATER THAN RS. 500 and DISCOUNT IS LESS THAN 10%
SELECT DISTINCT name, mrp, discountPercent FROM zepto
WHERE mrp > 500 AND discountPercent < 10 
ORDER BY mrp DESC, discountPercent DESC;

-- Insight from above is that the product are popular enough and don't required much discount to sell it.

-- 5). IDENTIFY THE TOP 5 CATEGORIES OFFERING THE HIGHEST AVERAGE DISCOUNT PERCENTAGE
SELECT DISTINCT category, ROUND(AVG(discountPercent),2) AS avg_discount FROM ZEPTO
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;

-- 6). FIND THE PRICE PER GRAM FOR PRODUCTS ABOVE 100g AND SORT BY BEST VALUE.
SELECT DISTINCT name, weightInGms, discountedSellingPrice, ROUND(discountedSellingPrice/weightInGms,2) AS price_per_gram FROM zepto
WHERE weightInGms >= 100 
ORDER BY price_per_gram;