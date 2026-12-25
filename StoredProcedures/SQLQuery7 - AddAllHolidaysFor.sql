SET DATEFIRST 1;
USE P_418_Import;
GO

CREATE OR ALTER PROCEDURE sp_AddAllHolidaysFor @year AS SMALLINT
AS
BEGIN
	EXEC sp_InsertHolidays @year, 'Новогодние праздники';
	EXEC sp_InsertHolidays @year, '23 февраля';
	EXEC sp_InsertHolidays @year, '8 марта';
	EXEC sp_InsertHolidays @year, 'Пасха';
	EXEC sp_InsertHolidays @year, 'Майские праздники';
	EXEC sp_InsertHolidays @year, 'Летние каникулы';
END