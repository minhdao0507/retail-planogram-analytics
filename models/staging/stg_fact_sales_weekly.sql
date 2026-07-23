select
    store_id,
    to_date(to_timestamp_ntz(week_start, 9)) as week_start,
    category_true,
    sales,
    qty,
    n_items,
    n_baskets,
    source,
    role
from {{ source('raw', 'fact_sales_weekly') }}
