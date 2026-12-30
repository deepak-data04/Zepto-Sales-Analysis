use zepto;
-- product with price = 0
select * from zepto_project
where Mrp = 0 or DiscountedSellingPrice = 0;

delete from zepto_project
where Mrp = 0;
set sql_safe_updates = 1;

-- convert paise to rupees 

select 
	Name,
    Mrp,
    DiscountedSellingPrice
from zepto_project_new;