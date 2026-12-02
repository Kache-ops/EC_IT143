-- Q1: How to keep track of when a record was last modified?

-- A: Use an after update trigger.

--ALTER TABLE dbo.t_hello_world
--ADD last_modified_date DATETIME DEFAULT GETDATE();



-- Google search: "tsql trigger update last modified date column"
-- https://stackoverflow.com/questions/9522982/t-sql-trigger-update
-- https://stackoverflow.com/questions/4574010/how-to-create-trigger-to-keep-track-of-last-changed-data

