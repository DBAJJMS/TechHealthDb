DROP TABLE IF EXISTS [dbo].[healthMetrics];
GO
--===============================================================================================================================================
--NOMBRE : [dbo].[healthMetrics]
--AUTOR : José Jorge Martínez Suárez.
--FECHA CREACIÓN : 09/06/2026
--DESCRIPCIÓN : Se crea la siguiente tabla para guardar las metricas de la actividad que realiza cada uno de los clientes del sisitema.
--EJEMPLO : SELECT * FROM [dbo].[healthMetrics]
--===============================================================================================================================================
CREATE TABLE [dbo].[healthMetrics](
	PK_healthMetric_id VARCHAR(10) PRIMARY KEY,
	FK_customer_id VARCHAR(10) NOT NULL,
	monthDate DATE NOT NULL,
	avgHeartRate INT NOT NULL CHECK(avgHeartRate BETWEEN 30 AND 200),
	avgRestingHeartRate INT NOT NULL CHECK(avgRestingHeartRate BETWEEN 30 AND 100),
	avgDailySteps INT NOT NULL CHECK(avgDailySteps > 0),
	avgSleepHours DECIMAL(3,1) NOT NULL CHECK(avgSleepHours BETWEEN 0 AND 24),
	avgDeepSleepHours DECIMAL(3,1) NOT NULL CHECK(avgDeepSleepHours BETWEEN 0 AND 12),
	avgDailyCalories INT NOT NULL CHECK(avgDailyCalories > 0),
	avgExerciseMinute INT NOT NULL CHECK(avgExerciseMinute > 0),
	avgStressLevel DECIMAL(3,1) CHECK(avgStressLevel BETWEEN 0 AND 10),
	avgBloodOxygen DECIMAL(4,1) NOT NULL CHECK(avgBloodOxygen BETWEEN 80 AND 100),
	totalActiveDays INT NOT NULL CHECK(totalActiveDays BETWEEN 0 AND 31),
	workoutFrequency INT NOT NULL CHECK(workoutFrequency BETWEEN 0 AND 7),
	achievementRate DECIMAL(3,2) CHECK(achievementRate BETWEEN 0 AND 1)
);
GO

ALTER TABLE dbo.healthMetrics ADD CONSTRAINT FKHealthMetricsCustomers 
    FOREIGN KEY (FK_customer_id) REFERENCES dbo.customers(PK_customer_id) 
    ON DELETE CASCADE ON UPDATE CASCADE;
GO