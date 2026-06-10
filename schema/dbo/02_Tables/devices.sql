DROP TABLE IF EXISTS [dbo].[devices];
GO
--===============================================================================================================================================
--NOMBRE : [dbo].[devices]
--AUTOR : José Jorge Martínez Suárez.
--FECHA CREACIÓN : 09/06/2026
--DESCRIPCIÓN : Se crea la siguiente tabla para guarar los dispositivos de cada uno de los clientes que estan en el sistema.
--EJEMPLO : SELECT * FROM [dbo].[devices]
--===============================================================================================================================================

CREATE TABLE [dbo].[devices](
	PK_device_id VARCHAR(10) PRIMARY KEY,
	FK_customer_id VARCHAR(10) NOT NULL,
	deviceType VARCHAR(100) NOT NULL,
    purchaseDate DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    last_sync_date DATE NOT NULL,
    firmwareVersion VARCHAR(10) NOT NULL,
    batteryLifeDays DECIMAL(3,1) NOT NULL CHECK (batteryLifeDays > 0),
    syncFrequencyDaily INT NOT NULL CHECK (syncFrequencyDaily > 0),
    activeHoursDaily DECIMAL(3,1) NOT NULL CHECK (activeHoursDaily BETWEEN 0 AND 24),
    totalStepsRecorded BIGINT NOT NULL CHECK (totalStepsRecorded > 0),
    totalWorkoutsRecorded INT NOT NULL CHECK (totalWorkoutsRecorded > 0),
    sleepTrackingEnabled BIT NOT NULL DEFAULT 0,
    heartRateMonitoringEnabled BIT NOT NULL DEFAULT 0,
    gpsEnabled BIT NOT NULL DEFAULT 0,
    notificationEnabled BIT NOT NULL DEFAULT 0,
    deviceStatus VARCHAR(50) NOT NULL CHECK (deviceStatus IN ('Active', 'Inactive', 'Retired'))
);
GO

ALTER TABLE dbo.devices ADD CONSTRAINT FKDevicesCustomers 
    FOREIGN KEY (FK_customer_id) REFERENCES dbo.customers(PK_customer_id) 
    ON DELETE CASCADE ON UPDATE CASCADE;
GO