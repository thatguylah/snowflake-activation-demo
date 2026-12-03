# snowflake-activation-demo

Stored proc to agent: a legacy, Teradata-style stored procedure refactored into a dbt project that runs as a
dbt Project on Snowflake, with a parity test against the legacy output.

- `models/staging`: 1:1 cleanup of TPC-H sample tables
- `models/marts/fct_daily_sales.sql`: incremental fact with a configurable lookback (`lookback_days`)
- `tests/assert_reconciles_with_legacy.sql`: fails if any grain differs from `LEGACY.DAILY_SALES` by more than 0.01%

Data: `SNOWFLAKE_SAMPLE_DATA.TPCH_SF1`.
