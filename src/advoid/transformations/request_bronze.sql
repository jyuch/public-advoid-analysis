CREATE STREAMING TABLE request_bronze
SELECT *
FROM STREAM READ_FILES(
    '${ingest_from}/request',
    format => 'json',
    schemaHints => 'occur TIMESTAMP'
  );