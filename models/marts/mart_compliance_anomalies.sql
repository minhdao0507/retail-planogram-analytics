-- Compliance quality check: flags stores where the compliance pipeline reported a
-- literal zero while source stock data existed for that period (a silent pipeline
-- failure, not a real store with zero compliance).
select store_id, category, pct_noncomp_stock05, pct_noncomp_stock06,
       pct_noncomp_stock07, pct_noncomp_stock08, flag_zero_anomaly
from {{ ref('stg_cube_compliance_beer') }}

union all

select store_id, category, pct_noncomp_stock05, pct_noncomp_stock06,
       pct_noncomp_stock07, pct_noncomp_stock08, flag_zero_anomaly
from {{ ref('stg_cube_compliance_dairy') }}
