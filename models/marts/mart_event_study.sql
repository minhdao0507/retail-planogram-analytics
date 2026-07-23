-- Event study: dairy sales indexed to each store's own pre-period, netted against
-- control for the same calendar weeks, aligned on weeks-since-implementation.
-- Reproduces the dip -> recovery -> positive trajectory the original analysis found,
-- which a fixed 8-week calendar window had averaged away.
with store_impl as (
    select store_id, impl_week_dairy as impl_week
    from {{ ref('stg_dim_store') }}
    where impl_week_dairy is not null
      and impl_week_dairy >= '2022-06-01'
),

test_weekly as (
    select store_id, week_start, sum(sales) as sales
    from {{ ref('stg_fact_sales_weekly') }}
    where category_true = 'dairy' and role = 'test_dairy'
    group by 1, 2
),

control_weekly as (
    select week_start, sum(sales) as control_sales
    from {{ ref('stg_fact_basket_control_dairy') }}
    group by 1
),

joined as (
    select
        t.store_id,
        t.week_start,
        t.sales,
        si.impl_week,
        datediff('week', si.impl_week, t.week_start) as rel_week,
        c.control_sales
    from test_weekly t
    join store_impl si on t.store_id = si.store_id
    left join control_weekly c on t.week_start = c.week_start
),

baselines as (
    select
        store_id,
        avg(case when rel_week between -13 and -1 then sales end)         as base_test,
        avg(case when rel_week between -13 and -1 then control_sales end) as base_control
    from joined
    group by 1
)

select
    j.store_id,
    j.week_start,
    j.rel_week,
    j.sales,
    j.control_sales,
    b.base_test,
    b.base_control,
    div0null(
        div0null(j.sales, b.base_test),
        div0null(j.control_sales, b.base_control)
    ) as index_vs_control
from joined j
join baselines b on j.store_id = b.store_id
where j.rel_week between -12 and 9
order by j.store_id, j.rel_week
