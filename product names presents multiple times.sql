use zepto;
select name, count(Sku_id) as "Number of SKUs"
from zepto_project
group by Name
having count(Sku_id) > 1
order by count(Sku_id) desc;