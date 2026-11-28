USE ROLE SYSADMIN;
USE WAREHOUSE SNOWPRO_C03_WH;
USE SCHEMA SNOWPRO_C03.PUBLIC;

-- Synthetic data with date locality for the pruning comparison.
CREATE OR REPLACE TRANSIENT TABLE PROFILE_ORDERS AS
WITH source_rows AS (
    SELECT SEQ4() AS row_id FROM TABLE(GENERATOR(ROWCOUNT => 600000))
)
SELECT
    row_id,
    DATEADD(day, FLOOR(row_id / 10000), '2026-10-01'::DATE) AS order_day,
    SHA2(TO_VARCHAR(row_id), 512) AS payload
FROM source_rows
ORDER BY order_day;

-- Compare the table scan nodes in Query Profile with persisted result reuse disabled.
ALTER SESSION SET USE_CACHED_RESULT = FALSE;

SELECT SUM(ASCII(payload)) AS checksum FROM PROFILE_ORDERS;

SELECT SUM(ASCII(payload)) AS checksum
FROM PROFILE_ORDERS
WHERE order_day = '2026-10-14'::DATE;

-- Execute the exact same statement twice. Check Query History for result reuse.
ALTER SESSION SET USE_CACHED_RESULT = TRUE;

SELECT SUM(ASCII(payload)) AS reuse_lab_checksum
FROM PROFILE_ORDERS
WHERE order_day = '2026-10-14'::DATE;

SELECT SUM(ASCII(payload)) AS reuse_lab_checksum
FROM PROFILE_ORDERS
WHERE order_day = '2026-10-14'::DATE;

ALTER SESSION UNSET USE_CACHED_RESULT;
