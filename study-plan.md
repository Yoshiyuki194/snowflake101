# SnowPro Core COF-C03 study plan

**November 29 to December 28, 2026 · Daily at 5 PM Singapore time**

December 28 is the target exam date for this plan. Use your booking date once you have it. The screenshot showed 27 days left in the trial, so check the actual expiry and balance in Snowsight on day one. Aim to finish the live labs by December 20 and save your work on December 21. [Trial accounts](https://docs.snowflake.com/en/user-guide/admin-trial-account)

## How to study

On a normal day, spend 10 minutes recalling yesterday's material, 25 to 35 minutes on a lab or topic, and 10 minutes on questions and notes. If you only have 10 minutes, answer three questions and write one rule you can explain tomorrow. Use the weekly checkpoint to catch up if you miss a day.

Start with the [15-question diagnostic](baseline.md) and [Lab 01](labs/01_setup.sql). Use the same small order dataset to practice loading, transformation, governance, tuning, and recovery. Your Student360 and governance notebooks are good references for the topics you've already tried.

If you've finished the starter SQL, use the [advanced notebooks](notebooks/README.md) on December 8 (file replay), December 10 (CDC), December 11 (pruning), December 14 (selective recovery), and December 17 (governance). Keep the mock exam dates and checkpoint reviews.

For mock practice, use Snowflake's **Core practice exam (COF-P03)** or fresh COF-C03 practice sets that match the current blueprint. The live exam has 100 multiple-choice and multiple-select questions in 115 minutes. Aim for 85% correct on two unseen timed sets, at least 75% in each domain across the two, and time left to revisit guesses. These are study targets. Snowflake reports the live exam on a scaled score. [Exam Details and study guide](https://learn.snowflake.com/en/certifications/snowpro-core-c03/?pdf_name=SnowProCoreStudyGuideC03) · [Official practice exam](https://learn.snowflake.com/en/certifications/snowpro-practice-exams/)

## Exam priorities

| COF-C03 domain | Exam weight | Practice |
| --- | ---: | --- |
| Architecture and AI Data Cloud features | 31% | Layers, table and view types, warehouses, storage, tooling, and Cortex use cases |
| Performance, querying, and transformation | 21% | Query Profile, pruning, caching, semi-structured SQL, and pipeline features |
| Account management and governance | 20% | Roles, authentication, access policies, and cost controls |
| Loading, unloading, and connectivity | 18% | Stages, file formats, COPY, ingestion options, drivers, and integrations |
| Collaboration | 10% | Recovery, cloning, secure sharing, listings, and Clean Rooms |

[Official exam details](https://learn.snowflake.com/en/certifications/snowpro-core-c03/) · [Official exam prep objectives](https://www.snowflake.com/wp-content/uploads/2022/03/OD-Cert_Prep-Datasheet.pdf)

## Week 1 · Architecture and governance

| Date | Time | What to do | Done when |
| --- | --- | --- | --- |
| Nov 29 | 40 min | **Baseline and setup**. Do 15 mixed COF-C03 questions, check your trial expiry in Snowsight, and pick a Pearson VUE slot to aim for. Run Lab 01 setup if time allows. | 15 questions scored and your top three gaps written down. |
| Nov 30 | 50 min | **Architecture and objects**. Draw storage, compute, and cloud services. In Lab 01, check your session context and compare permanent, transient, and temporary tables. Read where Iceberg, hybrid, and external tables fit. | Explain which layer handles a query, a grant, and stored data. |
| Dec 1 | 50 min | **Warehouses and storage**. Run the warehouse checks in Lab 01. Compare scale up, scale out, and auto-suspend. Sketch how micro-partition metadata enables pruning. | Choose a configuration for a slow query, a queue, and a sporadic lab workload. |
| Dec 2 | 45 min | **Tools, apps, and Cortex**. Reuse your existing Student360 or Agents notebook. Match Snowsight, Workspaces, Git, Snowflake CLI, Snowpark, Notebooks, Streamlit, Container Services, Cortex AI Functions, Cortex Search, and Cortex Analyst to use cases. | Explain when to use Cortex Search or Cortex Analyst from memory. |
| Dec 3 | 55 min | **Roles and authentication**. Run the role checks in Lab 02. Compare system, custom, and database roles, role inheritance, ownership, future grants, MFA, SSO, OAuth, key-pair authentication, and network policies. | Show the reader role can query the view and cannot query its base table. |
| Dec 4 | 50 min | **Governance and spend**. Use Lab 02 and your existing governance notebook. Compare masking, row access, tags, classification, lineage, and Trust Center. Find usage views and compare budgets with resource monitors. | Pick a control for a sensitive column, a regional filter, and a warehouse credit cap. |
| Dec 5 | 35 min | **Week 1 checkpoint**. Do 20 architecture and governance questions. Rewrite your five weakest explanations as recall cards. | Write a one-line rule for each missed or guessed question. |

## Week 2 · Loading, transformation, and performance

| Date | Time | What to do | Done when |
| --- | --- | --- | --- |
| Dec 6 | 55 min | **CSV stages and file formats**. Run Lab 03. Upload the sample CSV into a named internal stage, validate it, and load it. Compare user, table, named internal, and external stages. | Load three rows and explain what changes when the same COPY runs twice. |
| Dec 7 | 55 min | **JSON and semi-structured SQL**. Run Lab 04. Query `VARIANT`, cast fields, flatten an array, and compare `MERGE` with window-based deduplication. | Get five line items from two orders and explain why flattening changes the row count. |
| Dec 8 | 50 min | **Unload and unstructured data**. Unload the CSV rows from Lab 03 to a stage. Review CSV, JSON, and Parquet choices, plus directory tables, staged files, and scoped URLs. | Find the exported file with `LIST` and explain which URL type fits temporary access. |
| Dec 9 | 45 min | **Ingestion and connectivity**. Compare batch `COPY INTO`, file-based Snowpipe, and Snowpipe Streaming. Map CLI, drivers, Python, Kafka, and storage integrations to use cases. Explain events, file-load history, and streaming offsets at a high level. | Choose a loading path for nightly files, arriving files, and low-latency events. |
| Dec 10 | 55 min | **Streams, tasks, and dynamic tables**. Run Lab 05. Observe the stream before and after a committed `MERGE`. Inspect the suspended task and compare task graphs with dynamic table target lag. | Explain when the stream offset advances and when to choose a dynamic table. |
| Dec 11 | 55 min | **Performance and caching**. Run Lab 06. Compare profiles for pruning and scan volume. Toggle persisted result reuse and distinguish it from the warehouse cache. Review spill, queueing, and Query History. | Record partitions scanned versus total and name one likely cause for each bottleneck. |
| Dec 12 | 40 min | **Week 2 checkpoint**. Do 25 questions on ingestion, connectivity, transformation, and tuning. Pick one weak lab to rerun from memory. | Correct your three most confident wrong answers. |

## Week 3 · Optimization, recovery, sharing, and mock 1

| Date | Time | What to do | Done when |
| --- | --- | --- | --- |
| Dec 13 | 50 min | **Optimization choices**. Compare warehouse sizing, multi-cluster warehouses, clustering keys, Search Optimization, materialized views, and Query Acceleration. Use Query Profile to justify your choices. | Pick a first move for selective lookups, recurring aggregations, spilling, and queueing. |
| Dec 14 | 45 min | **Recovery and cloning**. Run the Time Travel and clone steps in Lab 07. Compare retention, Fail-safe, zero-copy cloning, and replication or failover. | Recover a deleted row in a clone and describe when Fail-safe applies. |
| Dec 15 | 45 min | **Sharing and listings**. Create the secure aggregate view in Lab 07. Draw the provider and consumer path. Compare direct shares, reader accounts, private and public listings, Marketplace, and Clean Rooms. | Choose a sharing option for three scenarios and name who pays for query compute. |
| Dec 16 | 60 min | **SQL pipeline capstone**. Rebuild the order flow from the staged CSV through JSON parsing, a stream-based change, and a secure aggregate. Review query performance after each major step. | Verify three loaded orders, five JSON line items, and the recovered row. |
| Dec 17 | 45 min | **Architecture and governance review**. Revisit your two weakest topics from the first checkpoint. Compare table types, workload sizing, role grants, and Cortex use cases out loud. | Answer ten fresh questions and add three scenario cards. |
| Dec 18 | 45 min | **CI and Snowflake Workspaces**. Review the GitHub CI check, open the lab files in Snowsight Workspaces, and optionally connect the repo if Git integration is available on your account. | Explain what CI checks and where you run the actual Snowflake SQL. |
| Dec 19 | 115 min | **Timed mock 1**. Take a fresh COF-C03 practice set with 100 questions and a 115-minute timer. Flag guesses as you go and record scores by domain afterward. | Record total score, weakest two domains, and whether pacing held. |

## Final stretch · Review, mock 2, and exam day

| Date | Time | What to do | Done when |
| --- | --- | --- | --- |
| Dec 20 | 50 min | **Fix mock 1 misses**. Review every wrong answer and guess. Rerun two short labs tied to your biggest gaps. | Explain each corrected rule without looking at your notes. |
| Dec 21 | 35 min | **Save your labs and notes**. Save query IDs, results, missed-question notes, and the one-page review sheet outside the trial. Suspend study compute when finished. | Open your saved notes and SQL without relying on the Snowflake trial. |
| Dec 22 | 45 min | **Weak-domain questions**. Do 20 to 25 fresh scenarios from your two weakest domains. If one domain is holding you back, spend the whole session on it. | Explain why the closest distractor is wrong for five questions. |
| Dec 23 | 115 min | **Timed mock 2**. Take a different 100-question COF-C03 practice set in 115 minutes. Compare scores, pace, and guesses with mock 1. | Use both scores and domain results to decide where to spend the remaining time. |
| Dec 24 | 35 min | **Review recurring mistakes**. Retest repeat misses. Practice switching among near-neighbor choices like Snowpipe vs. Streaming, budgets vs. resource monitors, and Time Travel vs. Fail-safe. | Correct three repeat misses and shrink your review sheet to one page. |
| Dec 25 | 15 min | **Holiday recall**. Do five closed-book explanations from your review sheet. Use your saved notes if the trial has ended. | Mark anything that still feels fuzzy and stop for the day. |
| Dec 26 | 45 min | **Final mixed set**. Do 30 fresh questions in 35 minutes. Review where you guessed and decide whether your readiness target is met. | Write a short decision using your two mocks, weak domains, and pace. |
| Dec 27 | 20 min | **Exam prep**. Review your one-page sheet. Check appointment time, ID, route or online system check, and get some rest. | Have the exam logistics and the first pass pacing plan ready. |
| Dec 28 | 10 min | **Target exam day**. If your exam is today, do five minutes of calm recall before check-in. If you booked later, do ten flashcards from your weakest domain. | Follow the date on your booking confirmation. |

If your appointment is December 29 to 31, do 15 minutes of recall from your weakest domain the day before. If your exam is earlier, move both mocks and the review of their misses ahead of the appointment.

## Track what you missed

Log guesses too. Write the rule in your own words and retest each marked topic two days later.

| Date | Domain | What I missed or guessed | Rule in my words | Retest |
| --- | --- | --- | --- | --- |
|  |  |  |  |  |

Save a one-page review sheet with the five choices you mix up most. Good candidates are scale up versus scale out, warehouse cache versus persisted results, Snowpipe versus Snowpipe Streaming, reader accounts versus direct shares, and Time Travel versus Fail-safe.

[Snowflake's Northstar learning track](https://www.snowflake.com/en/developers/northstar/) · [SQL labs and setup](labs/README.md)
