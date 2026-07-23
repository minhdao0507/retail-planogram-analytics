# Retail Planogram Analytics — dbt + Snowflake

A data engineering portfolio project built on a retail category-management case study:
auditing a retailer's claim that a planogram (shelf layout) change showed "no measurable
effect" after an 8-week A/B trial, and rebuilding the analysis pipeline to test that
claim properly.

## What this project demonstrates

- **Dimensional modeling**: raw transactional data (36M+ basket-level rows across test
  and control stores) reshaped into a clean staging → marts layer
- **Data quality guardrails**: schema tests, uniqueness/not-null checks, and a custom
  business-rule test (a share must fall within [0, 1]) — the exact class of bug that a
  broken metric formula in the original analysis produced
- **Behavioral execution tracking**: a mart that answers "did the intervention actually
  happen?" by measuring the share of sales still coming from delisted items, per store,
  per week — rather than trusting a compliance report at face value
- **Event-study design**: sales indexed to each store's own pre-period and netted
  against control, aligned on weeks-since-implementation (not a fixed calendar window),
  reproducing a dip → recovery → positive trajectory that a naive 8-week average erased

## Architecture

```
Raw parquet/CSV (materials/data-clean)
        │
        ▼
  Snowflake (RAW schema)         12 tables, ~85M rows, loaded via write_pandas
        │
        ▼
  dbt staging models              1:1 cleaned views, explicit type casting
        │
        ▼
  dbt marts (tested tables)
    ├─ mart_execution_compliance  did the reset happen on-shelf?
    ├─ mart_baseline_comparison   were test/control ever equivalent?
    ├─ mart_event_study           DiD aligned to each store's reset week
    └─ mart_compliance_anomalies silent-failure flags in the source pipeline
```

## Key result

The event-study mart reproduces the original finding almost exactly: a reset dip
immediately after implementation, recovery by week 7, and a positive trajectory by
week 8 — right where a fixed 8-week measurement window would have stopped looking.

| Weeks since reset | Median index vs. control |
|---|---|
| -4 | 1.02 |
| -1 | 0.96 |
| 0 | 0.92 |
| 1 | 0.94 |
| 4 | 0.96 |
| 7 | 1.02 |
| 8 | 1.11 |

An index of 1.0 means the store is tracking exactly with control's pre-period
relationship; below 1.0 means underperforming control, above means outperforming.

## Stack

Snowflake (warehouse), dbt-snowflake (transformation + tests), Looker/LookML
(semantic layer), Python/pandas (initial load only).

## Semantic layer (Looker / LookML)

`looker/` contains a LookML project on top of the marts: one view per mart
(`looker/views/*.view.lkml`) plus a model file wiring them into four explores
(`looker/retail_planogram_analytics.model.lkml`).

**Honest status:** this LookML was written directly against Looker's syntax and
modeling conventions, but has not been validated against a live Looker instance.
As of 2026, Looker no longer offers a self-serve trial; access requires a sales
demo call and enterprise pricing (~$36k+/year), which isn't practical for a
personal project. The code demonstrates familiarity with LookML's structure
(views, dimension groups, measures, explores) rather than hands-on platform
experience.

If you do have Looker access:

1. Create a connection (Admin → Connections) pointing at `PORTFOLIO_DB` /
   `PORTFOLIO_WH` on the same Snowflake account, named `snowflake_portfolio`
   (or update the `connection:` line in the model file to match).
2. Create a new LookML project and either paste in these files directly or point
   the project at this repo's `looker/` folder via Looker's git integration.
3. Validate the LookML (IDE → Validate LookML), then explore `mart_event_study`
   to see the index-vs-control trajectory, or `mart_execution_compliance` for the
   non-planogram sales share over time.

## Setup

1. Create a Snowflake account and load the source data (see project notes for the
   loading script; not included here since it's specific to the private source data).
2. Install dependencies:
   ```bash
   pip install dbt-snowflake
   ```
3. Configure `~/.dbt/profiles.yml` with a Snowflake connection using environment
   variables for credentials (never hardcode secrets):
   ```yaml
   retail_planogram_analytics:
     target: dev
     outputs:
       dev:
         type: snowflake
         account: "{{ env_var('SNOWFLAKE_ACCOUNT') }}"
         user: "{{ env_var('SNOWFLAKE_USER') }}"
         password: "{{ env_var('SNOWFLAKE_PASSWORD') }}"
         role: ACCOUNTADMIN
         database: PORTFOLIO_DB
         warehouse: PORTFOLIO_WH
         schema: ANALYTICS
         threads: 4
   ```
4. Run:
   ```bash
   dbt run
   dbt test
   ```

## Roadmap

- [x] Looker (LookML) semantic layer on the marts
- [ ] Looker dashboard/Look built on top of the explores
- [ ] DOMO dashboard as an alternate BI layer
- [ ] CI (GitHub Actions running `dbt test` on every push)

## Note on the data

The underlying dataset originates from a take-home analytics case study and has been
generalized here; no company names or proprietary business details are referenced.
