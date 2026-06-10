DROP TABLE IF EXISTS [dbo].[sales];
GO
--=========================================================================================================================================
--NOMBRE : [dbo].[sales]
--AUTOR : José Jorge Martínez Suárez.
--FECHA CREACIÓN : 09/06/2026
--DESCRIPCIÓN : Se crea la siguiente tabla para poder guardar las ventas del sistema.
--EJEMPLO : SELECT * FROM [dbo].[sales]
--=========================================================================================================================================
CREATE TABLE [dbo].[sales](
	PK_sale_id VARCHAR(10) PRIMARY KEY,
	FK_customer_id VARCHAR(10) NOT NULL,
	saleDate DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
	product_id VARCHAR(20) NOT NULL,
	nameProduct VARCHAR(100) NOT NULL,
	productCategory VARCHAR(50) NOT NULL CHECK(productCategory IN('Device', 'Accessory', 'Subscription')),
	unitPrice DECIMAL(10,2) NOT NULL CHECK(unitPrice > 0),
	quantity INT NOT NULL CHECK(quantity > 0),
	discountApplied DECIMAL(5,2) CHECK(discountApplied BETWEEN 0 AND 100),
	totalAmount AS (unitPrice * quantity * (1 - ISNULL(discountApplied,0)/100)),
	paymentMethod VARCHAR(50) NOT NULL CHECK(paymentMethod IN ('Credt card', 'PayPal', 'Bank Transfer')),
	subscriptionPlan VARCHAR(50),
	salesChannel VARCHAR(50) NOT NULL CHECK(salesChannel IN('Online', 'Retail', 'Direct Sales')),
	region VARCHAR(50) NOT NULL,
	salesRep_id VARCHAR(10) NOT NULL
);
GO

-- Add Foreign Key Constraints
ALTER TABLE dbo.sales ADD CONSTRAINT FKSalesCustomers 
    FOREIGN KEY (FK_customer_id) REFERENCES dbo.customers(PK_customer_id) 
    ON DELETE CASCADE ON UPDATE CASCADE;
GO
