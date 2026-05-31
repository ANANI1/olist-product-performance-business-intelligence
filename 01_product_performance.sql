---==============================
--- Product performance analysis
---==============================
select
   p.product_category_name,
   count(distinct oi.order_id) as total_orders,
   round(sum(pay.payment_value), 2) as total_revenu,
   round(avg(pay.payment_value), 2) as avg_order_value
from order_items oi
join products p
   on oi.product_id = p.product_id
join payments pay
   on oi.order_id = pay.order_id
group by p.product_category_name
order by total_revenu desc;