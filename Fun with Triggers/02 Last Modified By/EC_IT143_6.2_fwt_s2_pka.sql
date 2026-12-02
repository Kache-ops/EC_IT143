-- Q: How to keep track of who last modified a record?
-- A: The answer is probably a default of SUSER_NAME...

ALTER TABLE dbo.t_hello_world
ADD last_modified_by VARCHAR(50) DEFAULT SUSER_NAME();

