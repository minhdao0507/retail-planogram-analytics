select
    store_id,
    to_date(to_timestamp_ntz(date, 9)) as date,
    item_id,
    stock_qty
from {{ source('raw', 'fact_stock_dairy') }}
