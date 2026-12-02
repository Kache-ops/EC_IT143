-- Q: How would we keep a full history of every change, not just the last one?
-- A: Write each version into an audit table from the trigger instead of overwriting a column.

SELECT t.my_message
     , t.last_modified_by
     , t.last_modified_date
FROM dbo.t_hello_world AS t
ORDER BY 1;
