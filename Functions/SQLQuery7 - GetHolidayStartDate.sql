--SQLQuery7 - GetHolidayStartDate.sql
SET DATEFIRST 1;
USE P_418_Import;
GO

CREATE OR ALTER FUNCTION GetHolidaysStartDate(@year AS SMALLINT, @holiday_name AS NVARCHAR(50)) RETURNS DATE
AS
BEGIN
	RETURN 
	CASE	@holiday_name
	WHEN	N'Новогодние праздники' THEN	dbo.GetNewYearHolidaysStartDate(@year)
	WHEN	N'Пасха'				THEN	dbo.GetEasterDate(@year)
	WHEN	N'Летние каникулы'		THEN	dbo.GetSummerHolidaysStartDate(@year)
	ELSE	DATEFROMPARTS
			(
			@year,
			(SELECT [month] FROM Holidays WHERE holiday_name LIKE @holiday_name),
			(SELECT [day]	FROM Holidays WHERE holiday_name LIKE @holiday_name)
			)
	END
END