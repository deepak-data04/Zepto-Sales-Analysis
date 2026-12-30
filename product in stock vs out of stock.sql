use zepto;
select OutofStock, count(Sku_id)
from zepto_project
group by OutofStock;