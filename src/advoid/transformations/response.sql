CREATE STREAMING TABLE response AS
SELECT id,
  occur,
  response_code
FROM STREAM (response_bronze);