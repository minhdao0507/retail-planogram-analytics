select
    store_id,
    basket_id,
    item_id,
    to_date(to_timestamp_ntz(date, 9))        as date,
    time,
    unit_price,
    qty,
    sales,
    to_date(to_timestamp_ntz(week_start, 9))  as week_start,
    category_true
from {{ source('raw', 'fact_basket_control_dairy') }}
