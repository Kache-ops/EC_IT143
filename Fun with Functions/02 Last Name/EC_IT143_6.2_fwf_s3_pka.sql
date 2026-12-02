-- Q: How to extract the last name from the Contact Name?

-- A: The last name is everything to the right of that space.
--    ContactName = 'Alejandra Camino'  ->  'Camino'

-- Step 3: look at the raw column again.

SELECT t.ContactName
FROM dbo.t_w3_schools_customers AS t
ORDER BY 1;
