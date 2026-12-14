/**************************************************************************
CHAPTER 11 – Processing JSON and Arrays
Book: SQL for Data Analytics (Packt) · Database: sqlda (PostgreSQL)
Save as: sql-for-data-analytics/ch11_processing_json_and_arrays.sql
**************************************************************************/

-- Turn a table row into a JSON object
SELECT row_to_json(c) FROM customers c LIMIT 1;

-- Same, pretty-printed (second argument adds line breaks)
SELECT row_to_json(c, TRUE) FROM customers c LIMIT 1;

-- -> gets a JSON field by key
SELECT
	'{
		"a":1, "b":2, "c":3
	}'::JSON -> 'b' AS data;

-- #> follows a path into nested JSON (key 'b', array index 1, key 'd')
SELECT 
	'{
		"a":1, 
		"b": [{"d":4},{"d":6},{"d":4}],
		"c": 3
	}'::JSON #> ARRAY['b', '1', 'd'] AS data;

-- @> keeps rows whose JSONB contains the given key/value
SELECT *
FROM customer_sales
WHERE customer_json @> '{"customer_id":20}'::JSONB;

-- List each JSONB object's keys, with the value stored under each key
SELECT
	JSONB_OBJECT_KEYS(customer_json) as keys,
	customer_json -> JSONB_OBJECT_KEYS(customer_json)
FROM customer_sales;

-- JSONB_EACH expands each JSONB object into key/value rows
SELECT kv.key, kv.value
FROM customer_sales, JSONB_EACH(customer_json) AS kv;

-- Same key listing as above, with the column aliased in uppercase
SELECT
	JSONB_OBJECT_KEYS(customer_json) AS keys,
	customer_json -> JSONB_OBJECT_KEYS(customer_json)
FROM customer_sales;

-- JSON path: does the first sale exist?
SELECT jsonb_path_exists(customer_json, '$.sales[0]')
FROM customer_sales
LIMIT 3;

-- Look at the raw data
SELECT customer_json
FROM customer_sales;

SELECT * 
FROM customer_sales;

-- jsonb_path_query returns the value at a path
SELECT jsonb_path_query(customer_json, '$.sales[0]')
FROM customer_sales
LIMIT 3;

SELECT jsonb_path_query(customer_json, '$.sales[0].sales_amount')
FROM customer_sales
LIMIT 3;

-- [*] returns every array element, one row each
SELECT
	jsonb_path_query('{"test":[1,2,3]}', '$.test[*]');

SELECT
	jsonb_path_query('{"test":[7,8,9]}', '$.test[*]');

-- jsonb_path_query_array gathers matches into one array; ? (@ > 400) filters them
SELECT
	jsonb_path_query_array(
		customer_json,
		'$.sales[*].sales_amount ? (@ > 400)'
	)
FROM customer_sales
LIMIT 3;	

SELECT
	jsonb_path_query_array(
		customer_json,
		'$.sales[*].sales_amount'
	)
FROM customer_sales
LIMIT 3;

-- Without _array: one row per sales amount
SELECT
	jsonb_path_query(
		customer_json,
		'$.sales[*].sales_amount'
	)
FROM customer_sales
LIMIT 3;

-- Creating and modifying data in a JSONB field
