
DROP FUNCTION IF EXISTS dbo.udf_parse_last_name;
GO

CREATE FUNCTION dbo.udf_parse_last_name
(
    @v_combined_name AS VARCHAR(500)
)
RETURNS VARCHAR(100)
AS
/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s5_pka.sql (dbo.udf_parse_last_name)
PURPOSE: Fun with Functions - Step 5: create a user-defined scalar function that parses a last name

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/02/2026   PKA           1. Built this script for EC IT143

RUNTIME:
1s

NOTES:
Adapted from the folowing....
https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name

******************************************************************************************************************/
BEGIN
    DECLARE @v_last_name AS VARCHAR(100);

    SET @v_last_name = LTRIM(RIGHT(@v_combined_name, LEN(@v_combined_name) - CHARINDEX(' ', @v_combined_name)));

    RETURN @v_last_name;
END;
GO
