-- Were test and control groups ever equivalent?
-- Weekly (test - control) / control ratio, matching the analysts' own comparison,
-- to show the gap moving well before the trial started.
with sales as (
    select * from {{ ref('stg_fact_sales_weekly') }}
),

test_agg as (
    select category_true, week_start, sum(sales) as test_sales
    from sales
    where (category_true = 'beer'  and role = 'test_beer')
       or (category_true = 'dairy' and role = 'test_dairy')
    group by 1, 2
),

control_agg as (
    select category_true, week_start, sum(sales) as control_sales
    from sales
    where (category_true = 'beer'  and role = 'control_beer')
       or (category_true = 'dairy' and role = 'control_dairy')
    group by 1, 2
)

select
    t.category_true,
    t.week_start,
    t.test_sales,
    c.control_sales,
    div0null(t.test_sales - c.control_sales, c.control_sales) as ratio
from test_agg t
join control_agg c
    on t.category_true = c.category_true
   and t.week_start = c.week_start
order by 1, 2
