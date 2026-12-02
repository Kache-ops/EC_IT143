-- Step 5: test to see if the result of your after-update trigger worked as expected.

-- The column has to exist for the trigger to write to it
IF COL_LENGTH('dbo.t_hello_world', 'last_modified_by') IS NULL
    ALTER TABLE dbo.t_hello_world ADD last_modified_by VARCHAR(50) DEFAULT SUSER_NAME();
GO

-- Remove test rows if they are already there
DELETE FROM dbo.t_hello_world
WHERE my_message IN ('Hello World2', 'Hello World3', 'Hello World4', 'Hello World5');

-- Insert the column explicitly as NULL, so the DEFAULT cannot take the credit
-- for something the trigger is supposed to do.
INSERT INTO dbo.t_hello_world (my_message, last_modified_by)
VALUES ('Hello World4', NULL);

-- Before the change: last_modified_by is NULL
SELECT t.my_message, t.last_modified_by, t.last_modified_date
FROM dbo.t_hello_world AS t
WHERE t.my_message = 'Hello World4';

-- Change the row 
UPDATE dbo.t_hello_world
SET my_message = 'Hello World5'
WHERE my_message = 'Hello World4';

-- After the change: last_modified_by should now hold the login
SELECT t.my_message, t.last_modified_by, t.last_modified_date
FROM dbo.t_hello_world AS t
WHERE t.my_message = 'Hello World5';
