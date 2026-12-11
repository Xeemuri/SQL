--SQLQuery2 - sp_InsertLesson.sql
SET DATEFIRST 1;
USE P_418_Import;
GO
CREATE PROCEDURE sp_InsertLesson
		@group		AS	INT,
		@discipline	AS	SMALLINT,
		@teacher	AS	SMALLINT,
		@date		AS	DATE,
		@time		AS	TIME		OUTPUT,
		@lesson_number AS TINYINT	OUTPUT
AS
BEGIN
	PRINT (FORMATMESSAGE(N'%i	%s	%s %s',@lesson_number, DATENAME(WEEKDAY, @date), CAST(@date AS NCHAR(10)), CAST(@time AS NCHAR(8))));
	--INSERT Schedule	([group], discipline, teacher, [date], [time],[spent])
	--VALUES			(@group, @discipline, @teacher, @date, @time, 1);
	SET	@lesson_number	= @lesson_number+1;
	SET @time			= DATEADD(MINUTE, 95, @time);
END