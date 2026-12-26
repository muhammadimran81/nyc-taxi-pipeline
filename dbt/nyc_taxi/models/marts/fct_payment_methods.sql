select
    
    count(*)                         as trips,
    sum(total_amount)                as total_revenue,
    round(avg(tip_amount), 2)       as avg_tip,    
    trip_month, payment_method
from {{ ref('stg_yellow_trips') }}
group by trip_month, payment_method