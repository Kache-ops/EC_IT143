-- Q: How to extract the first name from the Contact Name?
--
-- Google search: "How to extract first name from contact name t-sql"
-- https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name
--
-- The first name is everything to the left of the first space.
-- CHARINDEX(' ', ContactName + ' ') returns the position of that space.
-- Adding the extra space keeps a single-word name from returning NULL.

SELECT t.ContactName
     , LEFT(t.ContactName, CHARINDEX(' ', t.ContactName + ' ') - 1) AS first_name
FROM dbo.t_w3_schools_customers AS t
ORDER BY 1;
