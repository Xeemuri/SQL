--SQLQuery0 - Check procedures.sql
SET DATEFIRST 1;
USE P_418_Import;

DELETE FROM Schedule;

EXEC sp_InsertSchedule N'P_418', N'Процедурное%C++%',N'Олег', N'2025-03-03';
EXEC sp_InsertSchedule N'P_418', N'%Объектно%C++%',N'Олег', N'2025-06-06';
EXEC sp_InsertSchedule N'P_418', N'%UML%',N'Олег', N'2025-09-18';
EXEC sp_InsertSchedule N'P_418', N'%Windows%',N'Олег', N'2025-10-09'; 
EXEC sp_InsertSchedule N'P_418', N'%MS SQL%',N'Олег', N'2025-11-14'; 
--EXEC sp_InsertSchedule N'P_418', N'%UML%',N'Олег', N'2025-12-05'; 
--EXEC sp_InsertSchedule N'P_418', N'%UML%',N'Олег', N'2025-12-26'; 
EXEC sp_SelectSchedule;

--SELECT COUNT(*) FROM Schedule;

--EXEC sp_AddAllHolidaysFor 2027;

--SELECT
--		[date]			AS	N'Дата',
--		holiday_name	AS	N'Праздник'

--FROM	DaysOFF
--JOIN	Holidays	ON	(holiday=holiday_id);