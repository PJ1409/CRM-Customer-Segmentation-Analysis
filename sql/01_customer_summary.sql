--Create customer dataframe 

select c.customer_id,
count(o.order_id) as order_count,
sum(o.total) as total_spend,
min(o.created_at::date) as first_order_date,
max(o.created_at::date) as last_order_date
from ecom.customers c
left join ecom.orders o 
ON c.customer_id = o.customer_id
AND o.payment_status = 'paid'
group by c.customer_id

