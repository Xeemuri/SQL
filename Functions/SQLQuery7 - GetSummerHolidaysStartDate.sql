--SQLQuery7 - GetSummerHolidaysStartDate.sql
SET DATEFIRST 1;
USE P_418_Import;
GO
CREATE OR ALTER FUNCTION GetSummerHolidaysStartDate(@year	AS SMALLINT) RETURNS DATE
AS
BEGIN
	DECLARE @start_date		AS	DATE	=	DATEFROMPARTS(@year,07,31);
	DECLARE @weekday		AS TINYINT	=	DATEPART(WEEKDAY, @start_date);
	SET		@start_date		= DATEADD(DAY, 1-@weekday, @start_date);
	RETURN @start_date;
END 