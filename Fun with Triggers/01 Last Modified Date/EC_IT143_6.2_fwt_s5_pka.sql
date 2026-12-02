-- Step 5: test the trigger. 

-- Remove test rows if they are already there
DELETE FROM dbo.t_hello_world
WHERE my_message IN ('Hello World2', 'Hello World3', 'Hello World4');

-- Load test rows (the DEFAULT fires here, so the column is populated on insert)
INSERT INTO dbo.t_hello_world (my_message)
VALUES ('Hello World2'), ('Hello World3');

-- See if the trigger worked
SELECT t.* FROM dbo.t_hello_world AS t;

-- Try it again
UPDATE dbo.t_hello_world
SET my_message = 'Hello World4'
WHERE my_message = 'Hello World3';

-- See if the trigger worked
SELECT t.* FROM dbo.t_hello_world AS t;
