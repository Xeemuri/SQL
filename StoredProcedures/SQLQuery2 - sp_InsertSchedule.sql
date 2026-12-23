--SQLQuery2 - sp_InsertSchedule.sql
SET DATEFIRST 1;
USE P_418_Import;
GO

ALTER PROCEDURE sp_InsertSchedule
	@group_name			AS	NVARCHAR(10),
	@discipline_name	AS	NVARCHAR(150),
	@teacher_name		AS	NVARCHAR(50),
	@start_date			AS	DATE
AS
BEGIN
	--Тело хранимой процедуры
	DECLARE	@group		AS	INT		= (SELECT group_id		FROM Groups			WHERE group_name=@group_name);
	DECLARE @discipline AS	SMALLINT= (SELECT discipline_id FROM Disciplines	WHERE discipline_name LIKE @discipline_name);
	DECLARE @number_of_lessons	AS	TINYINT	=	(SELECT number_of_lessons FROM Disciplines WHERE discipline_id=@discipline);
	DECLARE @teacher	AS	SMALLINT= (SELECT teacher_id	FROM Teachers		WHERE first_name = @teacher_name OR last_name=@teacher_name);
	--DECLARE @start_date	AS	DATE	= N'2025-03-03';
	DECLARE @start_time	AS	TIME	= (SELECT start_time FROM Groups WHERE group_id=@group);
	
	DECLARE @lesson_number		AS	TINYINT =
	(SELECT COUNT(lesson_id) FROM Schedule WHERE [group] = @group AND discipline = @discipline);
	DECLARE @date		AS	DATE	= IIF
	(
		(SELECT COUNT(lesson_id)FROM Schedule WHERE [group] = @group AND [date] = @start_date) <12,
		@start_date,
		dbo.GetNextLearningDate(@group_name, @start_date)
	);
	DECLARE @time		AS	TIME	= IIF
	(
		(SELECT MAX(time)FROM Schedule WHERE [group] = @group AND [date] = @start_date) IS NULL,
		@start_date,
		DATEADD(MINUTE,95,(SELECT MAX([time]) FROM Schedule WHERE [group] = @group AND [date] = @start_date))
	);

	WHILE	@lesson_number < @number_of_lessons
	BEGIN
			
			--PRINT (FORMATMESSAGE(N'%i	%s	%s %s',@lesson_number, DATENAME(WEEKDAY, @date), CAST(@date AS NCHAR(10)), CAST(@time AS NCHAR(8))));
			--INSERT Schedule	([group], discipline, teacher, [date], [time],[spent])
			--VALUES			(@group, @discipline, @teacher, @date, @time, 1);
			--SET	@lesson_number	= @lesson_number+1;
			--SET @time			= DATEADD(MINUTE, 95, @time);
			
			--PRINT (FORMATMESSAGE(N'%i	%s	%s %s',@lesson_number, DATENAME(WEEKDAY, @date), CAST(@date AS NCHAR(10)), CAST(@time AS NCHAR(8))));
			--INSERT Schedule	([group], discipline, teacher, [date], [time],[spent])
			--VALUES			(@group, @discipline, @teacher, @date, @time, 1);
			--SET	@lesson_number	= @lesson_number+1;
			--------------------------------------------------------------------------

			EXEC sp_InsertLesson @group, @discipline, @teacher, @date, @time OUTPUT, @lesson_number OUTPUT;
			EXEC sp_InsertLesson @group, @discipline, @teacher, @date, @time OUTPUT, @lesson_number OUTPUT;

			SET @date			= DATEADD(DAY, IIF(DATEPART(WEEKDAY, @date)=5, 3, 2), @date);
			SET @time			= @start_time;
	END
END