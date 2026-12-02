
-- Q: What are you curious about now?

SELECT t.ContactName
     , dbo.udf_parse_first_name(t.ContactName) AS ContactName_first_name
     , dbo.udf_parse_last_name(t.ContactName) AS ContactName_last_name
     
FROM dbo.t_w3_schools_customers AS t
ORDER BY 1;
