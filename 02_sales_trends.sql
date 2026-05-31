---=====================================
--- Top produits avec Windows fonctions
---=====================================
with product_sales as (
     select
	    p.product_category_name,
		round(sum(pay.payment_value), 2) as revenue
	 from order_items oi
	 join products p
	    on oi.product_id = p.product_id
	 join payments pay
	    on oi.order_id = pay.order_id
	 group by p.product_category_name
)
select
   product_category_name,
   revenue,
   rank() over(order by revenue desc) as revenue_rank
from product_sales