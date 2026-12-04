SELECT
    PersonPhone.BusinessEntityID,
    Person.FirstName,
    Person.LastName,
    PersonPhone.PhoneNumber,
    PhoneNumberType.Name AS PhoneNumberType
FROM Person.Person
INNER JOIN Person.PersonPhone
    ON PersonPhone.BusinessEntityID = Person.BusinessEntityID
INNER JOIN Person.PhoneNumberType
    ON PhoneNumberType.PhoneNumberTypeID = PersonPhone.PhoneNumberTypeID
WHERE PhoneNumberType.Name = 'Cell'
ORDER BY PersonPhone.BusinessEntityID;


/*
Missing Index Details from EC_IT143_W6.3_s1_PKA.sql - KACHE-OPS.AdventureWorks2022 (KACHE-OPS\USER (67))
The Query Processor estimates that implementing the following index could improve the query cost by 19.7808%.
*/


USE [AdventureWorks2022]
GO
CREATE NONCLUSTERED INDEX [<Name of Missing Index, sysname,>]
ON [Person].[PersonPhone] ([PhoneNumberTypeID])

GO


