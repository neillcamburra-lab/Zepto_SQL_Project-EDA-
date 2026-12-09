drop table if exists zepto;

CREATE TABLE zepto (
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

----Data Exploration


----count of rows
select count(*) from zepto;

---- sample data
select * from zepto
limit 10;

---null values
select * from zepto
where name is null
or 
category is null
or
mrp is null
or
discountpercent is null
or
discountedsellingprice is null
or
availablequantity is null
or
outofstock is null
or
quantity is null;


----Different Product Categories
select distinct category
from zepto
order by category;

--- Products in Stock vs Out Of Stock
select outofstock, count(sku_id)
from zepto
group by outofstock;

--- Products Names presented multiple times
select name, count(sku_id) as "Number of Skus"
from zepto
group by name
having count (sku_id) > 1
order by count(sku_id) desc;


----Data Cleaning

---- products with price = 0
select * from zepto
where mrp = 0 or discountedsellingprice = 0

delete from zepto
where mrp = 0

----Convert paise to rupias
  update zepto
 set mrp = mrp/100.0,
    discountedsellingprice = discountedsellingprice/100.0;

	select mrp, discountedsellingprice from zepto


---	Found top 10 best-value products based on discount percentage
select distinct name, mrp, discountpercent
from zepto
order by discountpercent desc
limit 10;
---Identified high-MRP products that are currently out of stock

select distinct name, mrp
from zepto
where outofstock = True and mrp > 300
order by mrp desc;

---Estimated potential revenue for each product category

select category,
       sum(discountedsellingprice * availablequantity) as total_revenue
from zepto
group by category
order by total_revenue;

---Find all products where MRP is greater than 500 discount is less < 10%

select distinct name, mrp, discountpercent
from zepto
where mrp > 500 and discountpercent < 10
order by mrp desc, discountpercent desc;

---Ranked top 5 categories offering highest average discounts

select category,
round (avg(discountpercent), 2) as avg_discount
from zepto
group by category
order by avg_discount desc
limit 5;
---Calculated price per gram to identify value-for-money products

 select distinct name, weightingms,
       round(discountedsellingprice / weightingms, 2) as price_per_gram
from zepto
where weightingms >= 100
order by price_per_gram;

---Grouped products based on weight into Low, Medium, and Bulk categories

select distinct name, weightingms,
case when weightingms < 1000 then 'Low'
       when weightingms < 5000 then 'Medium'
	   else 'Bulk'
	   end as weight_category
	   from zepto;
	   
---Measured total inventory weight per product category

select category,
sum(weightingms * availablequantity) as total_weight
from zepto
group by category
order by total_weight;