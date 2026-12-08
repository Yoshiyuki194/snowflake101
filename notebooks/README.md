# Advanced SnowPro Core notebooks

These five labs pick up where the starter SQL labs leave off. Each one gives you a small incident to investigate, a result to predict, and checks you can rerun after changing the inputs.

## Run in Snowsight

1. In a Git-backed Snowsight Workspace, open **Changes → Pull** on `main`. You can also download a notebook using GitHub's **Download raw file** button and upload it to a private Workspace.
2. Connect to the notebook service and select an existing X-Small query warehouse, such as `COMPUTE_WH`. Use `SYSADMIN` to set up a new study database or keep using the role that already owns it. The policy notebook lists its role separately.
3. Run the cells top to bottom the first time. The setup cell checks for `SNOWPRO_C03`, creates it if needed, and selects the notebook's schema. If you see a database permission error, switch to the role that owns `SNOWPRO_C03` and rerun the setup cell. [Find the database in Snowsight](../labs/README.md#find-the-study-database)
4. Keep the results you want. Use the final cleanup cell when you're done, then shut down the kernel and suspend the notebook service. Workspaces notebook services use a compute pool, and your SQL runs on the query warehouse.

[Sync a Git workspace](https://docs.snowflake.com/en/user-guide/ui-snowsight/workspaces-git) · [Run notebooks](https://docs.snowflake.com/en/user-guide/ui-snowsight/notebooks-in-workspaces/notebooks-in-workspaces-edit-run)

## Pick a lab

| Notebook | Time | What you’ll verify |
| --- | ---: | --- |
| [01 · Recover a broken file load](01_ingestion_replay.ipynb) | 45 to 55 min | Find a malformed CSV row, trace the reject to the file, and replay a deduplicated load. |
| [02 · Debug CDC and stale aggregates](02_cdc_and_freshness.ipynb) | 50 to 65 min | Apply inserts, updates, and deletes from a stream. Compare rollback with commit and refresh a stale aggregate. |
| [03 · Measure query pruning](03_pruning_and_scan_cost.ipynb) | 45 to 60 min | Vary the date filter and compare actual table-scan statistics across two data layouts. |
| [04 · Validate row and column policies](04_policy_validation.ipynb) | 40 to 55 min | Simulate how different roles see the same table. Use the secure-view path if your trial lacks native policies. |
| [05 · Restore selected rows](05_selective_recovery.ipynb) | 40 to 55 min | Recover deleted rows with Time Travel while preserving later legitimate edits. Check a secure aggregate against the repaired data. |

Each notebook creates its own `SNOWPRO_C03.ADV_*` schema and generates its own data. You can run the notebooks independently. Keep personal or production data outside these schemas because the fixture cells recreate their lab tables.
