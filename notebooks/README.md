# Advanced SnowPro Core notebooks

These five labs pick up where the starter SQL labs leave off. Each one gives you a small incident to investigate, a result to predict, and checks you can rerun after changing the inputs.

## Run in Snowsight

1. Use the database and X-Small warehouse from [Lab 01](../labs/01_setup.sql).
2. Download a notebook using GitHub's **Download raw file** button. In Snowsight, open a private **Workspace**, choose **Upload Files**, and open the uploaded notebook. You can also open the file in a Git-backed Workspace on `main`.
3. Connect to the notebook service, select `SNOWPRO_C03_WH` as the query warehouse, and use the role specified in the notebook. Run the cells top to bottom the first time. Then use the challenge to change an input and rerun the affected cells.
4. Keep the results you want. Use the final cleanup cell when you're done, then shut down the kernel and suspend the notebook service. Workspaces notebook services use a compute pool, and your SQL runs on the query warehouse.

[Upload workspace files](https://docs.snowflake.com/en/user-guide/ui-snowsight/workspaces-working) · [Run notebooks](https://docs.snowflake.com/en/user-guide/ui-snowsight/notebooks-in-workspaces/notebooks-in-workspaces-edit-run)

## Pick a lab

| Notebook | Time | What you’ll verify |
| --- | ---: | --- |
| [01 · Recover a broken file load](01_ingestion_replay.ipynb) | 45 to 55 min | Find a malformed CSV row, trace the reject to the file, and replay a deduplicated load. |
| [02 · Debug CDC and stale aggregates](02_cdc_and_freshness.ipynb) | 50 to 65 min | Apply inserts, updates, and deletes from a stream. Compare rollback with commit and refresh a stale aggregate. |
| [03 · Measure query pruning](03_pruning_and_scan_cost.ipynb) | 45 to 60 min | Vary the date filter and compare actual table-scan statistics across two data layouts. |
| [04 · Validate row and column policies](04_policy_validation.ipynb) | 40 to 55 min | Simulate how different roles see the same table. Use the secure-view path if your trial lacks native policies. |
| [05 · Restore selected rows](05_selective_recovery.ipynb) | 40 to 55 min | Recover deleted rows with Time Travel while preserving later legitimate edits. Check a secure aggregate against the repaired data. |

Each notebook creates its own `SNOWPRO_C03.ADV_*` schema and generates its own data. The notebooks can be run independently after Lab 01. Keep personal or production data outside these schemas because the fixture cells recreate their lab tables.
