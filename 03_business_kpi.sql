---===================================
--- Evolution des ventes dans le temps
---===================================
select
   date_trunc('month', o.order_purchase_timestamp::timestamp) as month,
   round(sum(p.payment_value), 2) as revenue
from orders o
join payments p
   on o.order_id = p.order_id
group by month
order by month