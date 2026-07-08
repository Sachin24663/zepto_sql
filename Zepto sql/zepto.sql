create table zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightinGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER


);


--Data Exploration

SELECT COUNT(*) FROM ZEPTO;
SELECT * FROM ZEPTO
LIMIT 10;
SELECT * FROM ZEPTO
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
discountedsellingprice IS NULL
OR
weightingms IS NULL
OR
outofstock IS NULL
OR
quantity IS NULL;

--DIFFERENT PRODUCT CATEGORY 
select distinct category
from zepto
order by category;

--product in stock vs outofstock
select outOfStock,count(sku_id)
from zepto
group by outofstock;

--product name present multiple times
select name,count(sku_id) as "numbersofsku"
from zepto
group by name
having count(sku_id) > 1
order by count(sku_id) DESC;

--data cleaning
--find the product which mrp is 0
select * from zepto
where mrp = 0 OR discountedsellingprice = 0;

DELETE from zepto
where mrp = 0;

--convert paise to rupees
UPDATE zepto
set mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0;
select mrp,discountedsellingprice
from zepto;

--find the top 10 best value products based on the discount percentage
select name,mrp,discountpercent
from zepto
order by discountpercent DESC
limit 10;

--what are the products with high mrp but out of stock
select distinct name,mrp
from zepto
where outofstock = TRUE and mrp > 300
order by mrp DESC;

--calculate estimated revenue for each category
select  category,
SUM(discountedsellingprice * availableQuantity) as "total_revenue"
from zepto
group by category
order by total_revenue ;

--find all the products where mrp is greater than 500 and discount is less than 10%

select name,mrp,discountpercent from zepto
where mrp > 500 and discountPercent < 10
order by mrp desc, discountpercent desc;

--identify the top 5 categories offering the highest average discount percentage
select category,
round(avg(discountpercent),2) as "Average_discount_percentage"
from zepto
group by category
order by avg(discountpercent) desc
limit 5;

--find the price per gram for products above 100g and sort by best value
select distinct name,discountedsellingprice,weightinGms,
round(discountedsellingprice/weightinGms),2 as "price_per_gram"
from zepto
where weightinGms >= 100
order by price_per_gram;

--group the products into categories like low,medium,bulk
select distinct name,weightinGms,
case when weightinGms < 1000 THEN 'LOW'
   WHEN weightinGms < 5000 THEN 'MEDIUM'
   ELSE 'BULK'
   END AS "WEIGHT_CATEGORY"
   from zepto
  
   order by weightinGms desc;
--what is the total inventory weight per category

select category,
sum(weightingms * availablequantity) as "total_weight"
from zepto
group by category
order by total_weight ;



