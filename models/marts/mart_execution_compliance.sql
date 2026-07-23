-- Was the planogram actually implemented on-shelf?
-- Behavioral check: share of category sales coming from items OUTSIDE the store's
-- planogram, weekly, per store. If a reset happened, this share must collapse.
select
    p.store_id,
    p.pog_type,
    p.week_start,
    p.sales,
    p.nonpog_sales,
    p.nonpog_share,
    case when p.nonpog_share < 0.15 then true else false end as compliant_week,
    s.role
from {{ ref('stg_fact_pog_share_weekly') }} p
left join {{ ref('stg_dim_store') }} s
    on p.store_id = s.store_id
