-- Q: How to extract the last name from the Contact Name?

-- Google search: "tsql get last name from full name right charindex"
-- https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name

SELECT t.ContactName
     , LTRIM(RIGHT(t.ContactName, LEN(t.ContactName) - CHARINDEX(' ', t.ContactName))) AS last_name
     , dbo.udf_parse_last_name(t.ContactName) AS last_name2
FROM dbo.t_w3_schools_customers AS t
ORDER BY 1;
