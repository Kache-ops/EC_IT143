
-- Q4: How to keep track of who last modified a record?
-- A4: This works for the server user and the initial INSERT only...


IF COL_LENGTH('dbo.t_hello_world', 'last_modified_by') IS NULL
    ALTER TABLE dbo.t_hello_world 
    ADD last_modified_by VARCHAR(50) DEFAULT SUSER_NAME();
