-- Q: How to extract the first name from the Contact Name?
-- A: Well, here is your problem...
--    ContactName = 'Alejandra Camino'  ->  'Alejandra'
--
-- Step 3: look at the raw column before changing anything.

SELECT t.ContactName
FROM dbo.t_w3_schools_customers AS t
ORDER BY 1;
