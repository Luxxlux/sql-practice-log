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
