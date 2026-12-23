--﻿--SQLQuery1 - sp_SelectSchedule.sql
SET DATEFIRST 1;
USE P_418_Import;
GO	--Применить

ALTER PROCEDURE sp_SelectSchedule
AS
BEGIN
	SELECT
		[ID]			=	lesson_id,
		[Группа]		=	group_name,
		[Дисциплина]	=	discipline_name,
		[Преподаватель] =	FORMATMESSAGE(N'%s %s %s', last_name,first_name,middle_name),
		[День]			=	DATENAME(WEEKDAY, [date]),
		[Дата]			=	[date],
		[Время]			=	[time]
	FROM	Schedule,Teachers,Disciplines,Groups
	WHERE	[group]			=	group_id
	AND		discipline		=	discipline_id
	AND		teacher			=	teacher_id
	;
END

--EXEC
--EXECUTE