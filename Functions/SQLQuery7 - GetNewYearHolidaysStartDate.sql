
SET DATEFIRST 1;
USE P_418_Import;
GO
CREATE OR ALTER FUNCTION GetNewYearHolidaysStartDate(@year AS SMALLINT)RETURNS DATE
AS
BEGIN
	DECLARE @start_date		AS	DATE	=	DATEFROMPARTS(@year ,1,1);
	DECLARE @weekday		AS	TINYINT =	DATEPART(WEEKDAY, @start_date);
	IF		@weekday = 1 OR @weekday > 4	SET		@start_date		=	DATEADD(DAY, -2, @start_date);
	ELSE	SET		@start_date		=	DATEADD(DAY, 1-@weekday, @start_date);
	RETURN @start_date;
END