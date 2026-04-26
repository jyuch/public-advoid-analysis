CREATE STREAMING TABLE response_bronze AS
SELECT *
FROM STREAM READ_FILES(
    '${ingest_from}/response',
    format => 'json',
    schemaHints => 'occur TIMESTAMP'
  );