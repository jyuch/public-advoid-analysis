CREATE OR REPLACE MATERIALIZED VIEW event AS
SELECT rq.id,
  rq.name,
  from_utc_timestamp(rq.occur, 'Asia/Tokyo') AS request_occur,
  from_utc_timestamp(rs.occur, 'Asia/Tokyo') AS response_occur,
  rq.op_code,
  rq.query_class,
  rq.query_type,
  rq.src_ip,
  rq.src_port,
  rs.response_code
FROM request rq
  LEFT OUTER JOIN response rs ON rq.id = rs.id