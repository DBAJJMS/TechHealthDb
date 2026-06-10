CREATE DATABASE TechHealthDb;
GO

USE TechHealthDb;
GO

SELECT * FROM sys.databases
WHERE [name] = 'TechHealthDb';

GO

--SELECT name FROM sys.tables;

--EXEC sp_help 'Customers';