---=====================================
--- Croissance mensuel avec LAG()
---=====================================
with monthly_sales as (
     select
	    date_trunc ('month', o.order_purchase_timestamp::timestamp) as month,
		round(sum(p.payment_value), 2) as revenue
	 from orders o
	 join payments p
	    on o.order_id = p.order_id
	 group by month
)
select 
   month,
   revenue,
   lag(revenue) over(order by month) as previous_month,
   round(
       (
	    revenue - 
		lag(revenue) over(
		      order by month
		) 
	) 
	/ 
	lag(revenue) over(
	       order by month
	)*100, 
    2
   ) as prowth_pct
from monthly_sales