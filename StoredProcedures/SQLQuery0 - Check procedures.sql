--SQLQuery0 - Check procedures.sql
SET DATEFIRST 1;
USE P_418_Import;

EXEC sp_InsertSchedule N'P_418', N'Объектно%С++',N'Олег', N'2025-05-23'
EXEC sp_SelectSchedule