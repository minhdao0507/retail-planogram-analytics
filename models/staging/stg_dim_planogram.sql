select
    store_id,
    item_id,
    pog_type,
    item_category,
    in_item_master
from {{ source('raw', 'dim_planogram') }}
