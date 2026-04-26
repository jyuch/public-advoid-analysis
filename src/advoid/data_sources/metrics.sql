CREATE OR REPLACE VIEW metrics WITH METRICS LANGUAGE YAML AS
$$
  version: 1.1
  comment: ""
  source : event
  dimensions:
    - name: Name
      expr: name
    - name: Op Code
      expr: op_code
    - name: Query Class
      expr: query_class
    - name: Query Type
      expr: query_type
    - name: Response Code
      expr: response_code
    - name: Source IP
      expr: src_ip
    - name: Request Year
      expr: date_trunc('DAY', request_occur)
    - name: Request Month
      expr: date_trunc('MONTH', request_occur)
    - name: Request Day
      expr: date_trunc('DAY', request_occur)
    - name: Request Hour
      expr: date_trunc('HOUR', request_occur)
    - name: Request Minute
      expr: date_trunc('MINUTE', request_occur)
    - name: Weekday
      expr: case weekday(request_occur)
        when 0 then '1_Monday'
        when 1 then '2_Tuesday'
        when 2 then '3_Wednesday'
        when 3 then '4_Thursday'
        when 4 then '5_Friday'
        when 5 then '6_Saturday'
        when 6 then '0_Sunday'
        end
    - name: Hour of Day
      expr: hour(request_occur)
  measures:
    - name: Count
      expr: count(1)
    - name: Average Latency Millisecond
      expr: avg(datediff(MILLISECOND, request_occur, response_occur))
$$;