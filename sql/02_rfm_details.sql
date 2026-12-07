-- Milestone 3: Recency, Frequency, Monetary per customer.
-- analysis_date is the day after the latest paid order in the dataset
-- (2026-06-15) -- see findings/02_rfm_distributions.md for why.
-- Used from notebooks/02_rfm_features.ipynb via pandas.read_sql.

select
    c.customer_id,
    date '2026-06-15' - o.last_order_date::date as recency,
    coalesce(o.frequency, 0) as frequency,
    coalesce(o.monetary, 0) as monetary
from ecom.customers c
left join (
    select
        customer_id,
        max(created_at) as last_order_date,
        count(*) as frequency,
        sum(total) as monetary
    from ecom.orders
    where payment_status = 'paid'
    group by customer_id
) AS o on o.customer_id = c.customer_id;