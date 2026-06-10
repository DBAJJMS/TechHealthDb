DROP TABLE IF EXISTS [dbo].[customers];
GO
--========================================================================================================================================
--NOMBRE : customers
--AUTOR : José Jorge
--FECHA CREACIÓN : 09/06/2026
--DESCRIPCIÓN : Se crea esta tabla para poder guardar los clientes del sistema.
--EJEMPLO : SELECT * FROM [dbo].[customers]
--========================================================================================================================================
CREATE TABLE [dbo].[customers](
	PK_customer_id VARCHAR(10) PRIMARY KEY,
	ageCustomer INT NOT NULL CHECK (ageCustomer BETWEEN 0 AND 120),
	genderCustomer CHAR(1) NOT NULL CHECK(genderCustomer IN('M', 'F')),
	cityCustomer VARCHAR(100) NOT NULL,
	stateCustomer VARCHAR(50),
	countryCustomer VARCHAR(50) NOT NULL,
	occupationCustomer VARCHAR(100),
	incomeBracket VARCHAR(20),
	registrationDate DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
	subscriptionType VARCHAR(50) NOT NULL CHECK(subscriptionType IN ('Basic', 'Premium', 'Enterprise'))
);
GO