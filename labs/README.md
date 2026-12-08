# Snowflake trial labs

Open [Lab 01](01_setup.sql) in Snowsight **Workspaces** and use **Run All** (`⌘⇧↵` on macOS) to create the study database and warehouse. For the other labs, run a few statements at a time so you can see what changed. Lab 02 uses `SYSADMIN` and `SECURITYADMIN` to set up a dedicated study role. Use a fresh SQL file or session for the role, cache, and recovery exercises.

Lab 01 creates `SNOWPRO_C03` first, then an X-Small warehouse with a two-minute idle auto-suspend. Check the trial balance in Snowsight and suspend the study warehouse after you finish a session. Save results and notes locally before the trial ends. [Run All shortcut](https://docs.snowflake.com/en/user-guide/ui-snowsight/workspaces-working#keyboard-shortcuts) · [Trial accounts](https://docs.snowflake.com/en/user-guide/admin-trial-account)

### Find the study database

Run the first three statements in Lab 01 and check that the third statement returns the `SNOWPRO_C03` row. Then use **Switch role** under your profile in the lower-left corner to select `SYSADMIN` for the **Databases** tab. Clear the explorer's search or filters if needed. The role at the top of a SQL file applies to that file, and the explorer uses the profile role. [Roles in Workspaces](https://docs.snowflake.com/en/user-guide/ui-snowsight/workspaces#roles-in-workspaces)

| Lab | Run and check |
| --- | --- |
| [01 · Setup and objects](01_setup.sql) | Confirm your role, warehouse, database, and schema. Compare table types in `SHOW TABLES` and check which tables a new session can see. |
| [02 · Roles and governance](02_roles_and_governance.sql) | Check that the reader role gets one row from the secure view. Run the base-table query separately and expect a permissions error. Then reset the worksheet role. |
| [03 · Load and unload a CSV](03_copy_and_unload.sql) | Create the stages and table. In Snowsight, go to **Ingestion → Add Data → Load files into a Stage** and upload [orders.csv](data/orders.csv) to `SNOWPRO_C03.PUBLIC.ORDERS_INBOUND`. Continue at `LIST`. Expect three rows totaling `81.75` and one export file. Rerun the load with the same staged file and check the row count. |
| [04 · JSON and window functions](04_json_and_windows.sql) | Expect five flattened rows from two orders. In the deduplication query, check that order `1001` keeps the `09:00` version. |
| [05 · Streams and tasks](05_streams_and_tasks.sql) | Expect two stream rows before the manual `MERGE`, zero pending rows after it commits, and two records in `ORDER_STATUS`. Check that the example task is suspended. |
| [06 · Query Profile and cache](06_query_profile_and_cache.sql) | Run the two scan queries separately. In **Monitoring → Query History**, open their profiles and compare partitions scanned, bytes scanned, and any warehouse cache indicator. Run the exact result-reuse query twice in the same session and check what changed. If both scans touch the same number of partitions, save that observation and explain what data layout would make pruning possible. |
| [07 · Recovery and sharing](07_recovery_and_sharing.sql) | Run Lab 03 first. Keep the delete and query-ID capture together in one worksheet session. Expect two rows after the delete and three in the historical clone. The secure aggregate shows East with `41.25` and West with `40.50`. Sketch how a consumer account would access it through a share. |

Run the capstone by repeating Labs 03 through 07 and recording what each step proves. Keep the SQL, your output checks, and short notes in the repo or on your computer.

For the December 18 Git exercise, open the branch in Workspaces if your account supports a Git-backed workspace. The GitHub Actions job parses SQL on pushes and pull requests. Running the queries and verifying results happens in Snowsight. [Git-backed Workspaces](https://docs.snowflake.com/en/user-guide/ui-snowsight/workspaces-git)

When you're done for the day, select the study warehouse in **Compute** and suspend it, or run this as the warehouse owner in your study worksheet.

```sql
ALTER WAREHOUSE SNOWPRO_C03_WH SUSPEND;
```

[Staging files](https://docs.snowflake.com/en/user-guide/data-load-local-file-system-stage-ui) · [Streams](https://docs.snowflake.com/en/user-guide/streams-intro) · [Persisted query results](https://docs.snowflake.com/en/user-guide/querying-persisted-results) · [Time Travel](https://docs.snowflake.com/en/user-guide/data-time-travel) · [Secure Data Sharing](https://docs.snowflake.com/en/user-guide/data-sharing-intro)
