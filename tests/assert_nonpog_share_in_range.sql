-- Guardrail test: nonpog_share is a proportion of sales and must fall within [0, 1].
-- A value outside this range means a metric formula or join has gone wrong
-- (the exact class of bug this whole project set out to catch).
select *
from {{ ref('stg_fact_pog_share_weekly') }}
where nonpog_share < 0 or nonpog_share > 1
