select
    store_id,
    'dairy' as category,
    pct_noncomp_stock05,
    pct_noncomp_stock06,
    pct_noncomp_stock07,
    pct_noncomp_stock08,
    pct_noncomp_basket05,
    pct_noncomp_basket06,
    pct_noncomp_basket07,
    pct_noncomp_basket08,
    flag_zero_anomaly
from {{ source('raw', 'cube_compliance_dairy_fixed') }}
