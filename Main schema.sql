create database zepto;
show databases;
select database();
use zepto;
show tables;
create table zepto_project(
Sku_id serial primary key,
Category varchar(120),
Name varchar(150) not null,
Mrp numeric(8,2),
DiscountPercent numeric(5,2),
AvailableQuantity integer,
DiscountedSellingPrice numeric(8,2),
WeightinGms integer,
OutofStock boolean,
Quantity integer );

-- data exploration  
-- count of rows 
select count(*) from zepto_project;
-- sample data 
select * from zepto_project limit 10;
-- null values
select count(*) as null_count
from zepto_project
where Name is null
or
Category is null
or
Mrp is null
or
DiscountPercent is null
or
DiscountedSellingPrice is null
or
WeightinGms is null
or
AvailableQuantity is null
or
OutofStock is null
or 
Quantity is null;




