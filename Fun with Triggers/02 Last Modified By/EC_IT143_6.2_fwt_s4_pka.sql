USE EC_IT143_DA;
GO

DROP TRIGGER IF EXISTS trg_hello_world_last_mod_by;
GO

CREATE TRIGGER trg_hello_world_last_mod_by
ON dbo.t_hello_world
AFTER UPDATE
AS

/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_s4_pka.sql (trg_hello_world_last_mod_by)
PURPOSE: Fun with Triggers - Step 4: create an AFTER UPDATE trigger that stamps WHO changed the row

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/02/2026   PKA           1. Built this script for EC IT143

RUNTIME:
1s

NOTES:
Runs after any UPDATE on dbo.t_hello_world and sets last_modified_by to SUSER_NAME(),
the login that executed the statement.
https://learn.microsoft.com/en-us/sql/t-sql/functions/suser-name-transact-sql

******************************************************************************************************************/
    BEGIN

        -- Same guard as the date trigger: stop the indirect recursion between
        -- the two AFTER UPDATE triggers on this table.
        IF TRIGGER_NESTLEVEL() > 1 RETURN;

        UPDATE dbo.t_hello_world
        SET last_modified_by = SUSER_NAME()
        WHERE my_message IN (SELECT DISTINCT my_message FROM Inserted);

    END;
GO
