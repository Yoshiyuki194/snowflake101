USE ROLE SYSADMIN;
USE WAREHOUSE SNOWPRO_C03_WH;
USE SCHEMA SNOWPRO_C03.PUBLIC;

CREATE OR REPLACE TABLE JSON_ORDERS AS
SELECT PARSE_JSON(column1) AS payload
FROM VALUES
    ('{"order_id":1001,"captured_at":"2026-11-01 09:00:00","items":[{"sku":"A","quantity":1},{"sku":"B","quantity":2}]}'),
    ('{"order_id":1002,"captured_at":"2026-11-01 11:00:00","items":[{"sku":"A","quantity":2},{"sku":"C","quantity":1},{"sku":"D","quantity":1}]}');

-- Two parent rows become five line items.
SELECT
    orders.payload:order_id::NUMBER AS order_id,
    item.index AS line_index,
    item.value:sku::VARCHAR AS sku,
    item.value:quantity::NUMBER AS quantity
FROM JSON_ORDERS AS orders,
    LATERAL FLATTEN(INPUT => orders.payload:items) AS item
ORDER BY order_id, line_index;

-- Compare the window function before and after QUALIFY removes the older version.
WITH versions AS (
    SELECT
        payload:order_id::NUMBER AS order_id,
        payload:captured_at::TIMESTAMP_NTZ AS captured_at
    FROM JSON_ORDERS
    UNION ALL
    SELECT 1001, '2026-11-01 08:00:00'::TIMESTAMP_NTZ
)
SELECT order_id, captured_at
FROM versions
QUALIFY ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY captured_at DESC) = 1
ORDER BY order_id;
