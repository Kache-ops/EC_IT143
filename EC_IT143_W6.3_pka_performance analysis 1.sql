SELECT
    CustomerID,
    OrderDate,
    TotalDue
FROM Sales.SalesOrderHeader
WHERE TotalDue > 10000
ORDER BY TotalDue DESC;


/*
Missing Index Details from EC_IT143_W6.3_s2_PKA.sql - KACHE-OPS.AdventureWorks2022 (KACHE-OPS\USER (91))
The Query Processor estimates that implementing the following index could improve the query cost by 87.225%.
*/


USE [AdventureWorks2022]
GO
CREATE NONCLUSTERED INDEX [<Name of Missing Index, sysname,>]
ON [Sales].[SalesOrderHeader] ([TotalDue])
INCLUDE ([OrderDate],[CustomerID])
GO

