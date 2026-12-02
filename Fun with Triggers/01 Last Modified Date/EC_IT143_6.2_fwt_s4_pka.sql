
DROP TRIGGER IF EXISTS trg_hello_world_last_mod;
GO

CREATE TRIGGER trg_hello_world_last_mod
ON dbo.t_hello_world
AFTER UPDATE
AS

/*****************************************************************************************************************
NAME:    dbo.trg_hello_world_last_mod
PURPOSE: Hello world last modified trigger

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/02/2026   PKA           1. Built this script for EC IT143

RUNTIME:
1s

NOTES:
Keep track of the last modified date for each row in the table.
Adapted from the following....
https://stackoverflow.com/questions/9522982/t-sql-trigger-update

******************************************************************************************************************/
    BEGIN
  


        UPDATE dbo.t_hello_world
        SET last_modified_date = GETDATE()
        WHERE my_message IN (SELECT DISTINCT my_message FROM Inserted);
    
    END;
GO
