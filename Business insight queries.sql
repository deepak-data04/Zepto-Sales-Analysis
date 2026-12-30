-- find the top 10 best values product based on the discount percentage
select distinct Name, Mrp, DiscountPercent
from zepto_project_new
order by DiscountPercent desc
limit 10;
 
-- what are products with high MRP but out of stock 
select distinct Name,
	cast(Mrp / 100 as decimal (10,2)) as Mrp
from zepto_project_new
where OutofStock = true
 and Mrp > 30000 
order by Mrp desc;

-- calculate estimated revenue for each category
select category,cast(sum(Mrp) / 100 as decimal(12,2)) as Estimated_Revenue
From zepto_project_new
group by Category
order by Estimated_Revenue desc;

-- find all product where MRP is greater than rs 500 and discount is less than 10%
select distinct Name, cast(Mrp / 100 as decimal(10,2)) as Mrp,
DiscountPercent
from zepto_project_new 
where Mrp > 500 and DiscountPercent < 10
order by Mrp desc, DiscountPercent desc;
 
-- identifying the top 5 categories offering the highest average discount percentage
select Category,
cast(avg(DiscountPercent) as decimal(10,2)) as avg_discount
from zepto_project_new
group by Category
order by avg_discount desc
limit 5;

-- find the price per gram for product above 100g and sort by best value 
select Name,
cast(Mrp / 100 as decimal(10,2)) as Mrp,
cast((Mrp / 100.0) / (WeightinGms / 1000.0) as decimal(10,2)) as price_per_gram
from zepto_project_new
where WeightinGms > 100
order by price_per_gram asc;
  
-- group the products into categories like low, medium, bulk
select name,
cast(Mrp / 100 as decimal(10,2)) as Mrp,
case 
	when WeightinGms < 500 then 'Low'
    when WeightinGms between 500 and 1000 then 'Medium'
    else 'Bulk'
End as product_category
from zepto_project_new;

-- what is the total inventory weight per category
select Category,
cast(sum(WeightinGms) / 1000.0 as decimal(12,2)) as total_weight_KG
from zepto_project_new
group by Category
order by total_weight_KG desc;