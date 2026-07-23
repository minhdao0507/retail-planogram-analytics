select
    store_id,
    to_date(to_timestamp_ntz(week_start, 9)) as week_start,
    pog_type,
    sales,
    nonpog_sales,
    nonpog_share
from {{ source('raw', 'fact_pog_share_weekly') }}
