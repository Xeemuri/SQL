--SQLQuery2 - INSERT Schedule.sql
USE P_418_Import
SET DATEFIRST 1;
DECLARE @group			AS	INT		= (SELECT group_id		FROM Groups			WHERE group_name = N'P_418');
DECLARE @discipline		AS	SMALLINT= (SELECT discipline_id FROM Disciplines	WHERE discipline_name LIKE N'Процедурное%C++');
DECLARE @number_of_lessons	AS	TINYINT	=	(SELECT number_of_lessons	FROM Disciplines WHERE discipline_id = @discipline);
DECLARE @lesson_number		AS	TINYINT = 0;
DECLARE @teacher		AS	SMALLINT= (SELECT teacher_id	FROM Teachers		WHERE first_name = N'Олег');
DECLARE @start_time		AS	TIME	= (SELECT start_time FROM  Groups WHERE group_id = @group);
DECLARE @start_date		AS	DATE	= N'2025-03-03';


DECLARE @date			AS	DATE	= @start_date;
DECLARE @time			AS	TIME	= @start_time;

WHILE	@lesson_number < @number_of_lessons
BEGIN
		PRINT (FORMATMESSAGE(N'%i	%s	%s %s',@lesson_number,DATENAME(WEEKDAY,@date),CAST(@date AS NCHAR(10)),CAST(@time AS NCHAR(8))));
		INSERT Schedule ([group], discipline, teacher, [date], [time], [spent])
		VALUES(@group, @discipline, @teacher, @date,@time, 1);
		SET @lesson_number	= @lesson_number+1;
		SET @time			= DATEADD(MINUTE, 95, @time);
		PRINT (FORMATMESSAGE(N'%i	%s	%s %s',@lesson_number,DATENAME(WEEKDAY,@date),CAST(@date AS NCHAR(10)),CAST(@time AS NCHAR(8))));
		INSERT Schedule ([group], discipline, teacher, [date], [time], [spent])
		VALUES(@group, @discipline, @teacher, @date,@time, 1);
		SET @lesson_number	= @lesson_number+1;
		SET @date			= DATEADD(DAY,IIF(DATEPART(WEEKDAY, @date) = 5, 3, 2), @date);
		SET @time			= @start_time;
END

INSERT Schedule ([group], discipline, teacher, [date], [time], [spent])
VALUES(@group, @discipline, @teacher, @date,@time, 1);
SELECT * FROM Schedule;