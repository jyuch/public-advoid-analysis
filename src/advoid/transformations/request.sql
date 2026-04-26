CREATE STREAMING TABLE request AS
SELECT id,
  name,
  occur,
  op_code,
  query_class,
  query_type,
  src_ip,
  src_port
FROM STREAM (request_bronze);