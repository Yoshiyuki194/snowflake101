# SnowPro Core starting quiz

Set a 20-minute timer. Choose one answer unless the question says **Select two**. Mark your guesses. After scoring, write down three topics to revisit during the first week. These are original practice questions for finding gaps.

1. **Architecture.** Two independent warehouses read the same permanent table. Which statement is true?
   - A. Each warehouse owns a separate copy of the table.
   - B. Both warehouses use shared storage and have independent compute.
   - C. Each warehouse must run in its own Snowflake account.
   - D. Both warehouses share one local disk cache.
2. **Concurrency.** A dashboard warehouse queues queries during peak traffic. Individual queries run quickly once started. Which change directly addresses the queue?
   - A. Extend table retention.
   - B. Increase the number of file formats.
   - C. Use a multi-cluster warehouse if available.
   - D. Set `USE_CACHED_RESULT` to `FALSE`.
3. **Object types.** An intermediate table should survive the session. The team accepts limited Time Travel and does not need Fail-safe for the data. Which table type fits?
   - A. Transient.
   - B. Temporary.
   - C. Permanent.
   - D. External.
4. **Cortex.** Which **two** pairings match the service to the task?
   - A. Cortex Search for retrieval over help-center articles.
   - B. Cortex Analyst for natural-language questions about structured sales metrics.
   - C. Cortex Search for suspending a warehouse.
   - D. Cortex Analyst for granting roles to users.
5. **Storage.** What does micro-partition metadata help Snowflake do?
   - A. Select which users are allowed to log in.
   - B. Choose a cloud provider for each query.
   - C. Synchronize local caches across warehouses.
   - D. Skip partitions that cannot satisfy a filter.
6. **Roles.** A user has a role with `SELECT` on a table and `USAGE` on the warehouse. Which **two** additional `USAGE` grants does the role need to resolve the table?
   - A. Database.
   - B. Schema.
   - C. Share.
   - D. Organization.
7. **Governance.** Employees should see only rows from their own region. Which feature directly enforces the rule?
   - A. Resource monitor.
   - B. Data classification.
   - C. Row access policy.
   - D. Storage integration.
8. **Costs.** An admin wants to suspend one virtual warehouse at a credit threshold. What should the admin configure?
   - A. Resource monitor with a suspend action.
   - B. A tag on a view.
   - C. A network rule.
   - D. Auto-resume alone.
9. **Loading.** A data engineer wants to find errors in a staged CSV before rows are written. Which statement fits?
   - A. `COPY INTO @stage`.
   - B. `GET`.
   - C. `CREATE STREAM`.
   - D. `COPY INTO <table>` with `VALIDATION_MODE = 'RETURN_ERRORS'`.
10. **Ingestion.** An application produces records continuously and wants low-latency ingestion without producing files first. Which Snowflake service fits?
    - A. A scheduled CSV bulk load.
    - B. Snowpipe Streaming.
    - C. File-based Snowpipe triggered by object notifications.
    - D. A zero-copy clone.
11. **Connectivity.** What lets Snowflake access a supported cloud storage location through a configured cloud identity rather than embedding credentials in a named external stage definition?
    - A. Network policy.
    - B. File format.
    - C. Storage integration.
    - D. Query tag.
12. **Semi-structured data.** Each row stores a JSON order with an items array. Which feature returns one row per item and keeps the parent order available?
    - A. `LATERAL FLATTEN`.
    - B. `GROUP BY` on the order ID.
    - C. `RESULT_SCAN`.
    - D. `QUALIFY` on a calculated column.
13. **Caching.** Which change directly disables reuse of persisted query results for the current session so you can inspect a fresh execution?
    - A. Turn off auto-suspend.
    - B. Set `USE_CACHED_RESULT` to `FALSE`.
    - C. Create a resource monitor.
    - D. Set a shorter Time Travel retention period.
14. **Change tracking.** You query a stream and see two pending records. Which operation advances its offset?
    - A. A second `SELECT` from the stream.
    - B. Opening Query History.
    - C. Suspending the warehouse.
    - D. Committing a DML statement that consumes the stream.
15. **Sharing and recovery.** Your team needs to inspect a table as it was before a mistaken delete and let a Snowflake partner query a secure aggregate view. Which **two** features match those needs?
    - A. Time Travel within retention for the historical version.
    - B. Warehouse resizing for the historical version.
    - C. Secure Data Sharing for the view.
    - D. Fail-safe as the standard self-service way to query historical rows.

<details>
<summary>Answers and explanations</summary>

1. **B.** Storage and compute are separate. Both warehouses can read the same stored table with their own compute.
2. **C.** Extra clusters add capacity for concurrent queries. Sizing up can help a compute-bound individual query.
3. **A.** Transient tables survive sessions and have no Fail-safe. Temporary tables are session-scoped.
4. **A and B.** Cortex Search supports retrieval over text. Cortex Analyst answers questions over structured data using a semantic layer.
5. **D.** Metadata about each micro-partition helps identify partitions that can be skipped.
6. **A and B.** Access to the table also requires access to its containing database and schema.
7. **C.** Row access policies decide which rows are visible. Masking policies are for column values.
8. **A.** A resource monitor can suspend a user-managed warehouse when configured to act at a threshold.
9. **D.** The validation option checks staged input and reports errors instead of loading rows.
10. **B.** Snowpipe Streaming ingests rows directly. File-based Snowpipe loads staged files.
11. **C.** A storage integration uses a Snowflake-generated cloud identity and an allowed set of locations.
12. **A.** A lateral `FLATTEN` expands the array and can reference columns from the parent row.
13. **B.** The parameter controls persisted result reuse. Warehouse disk caching is a separate mechanism.
14. **D.** The committed stream-consuming DML advances the offset. A plain query leaves it in place.
15. **A and C.** Time Travel exposes historical table data during retention. A secure view can be published through a share.

</details>
