select
    store_id,
    role,
    is_test_beer,
    is_test_dairy,
    is_control_beer,
    is_control_dairy,
    to_date(to_timestamp_ntz(impl_week_beer, 9))  as impl_week_beer,
    to_date(to_timestamp_ntz(impl_week_dairy, 9)) as impl_week_dairy
from {{ source('raw', 'dim_store') }}
