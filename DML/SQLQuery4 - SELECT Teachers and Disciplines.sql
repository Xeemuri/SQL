--SQLQuery4 - SELECT Teachers and Disciplines.sql
USE P_418_Import

SELECT 
		[Преподаватель]		=	FORMATMESSAGE(N'%s %s %s', last_name, first_name, middle_name),
		[Опыт преподавания]	=	CAST(DATEDIFF(HOUR, work_since, GETDATE())/365.25/24 AS INT) 
FROM Teachers

SELECT
		[Преподаватель]		=	FORMATMESSAGE(N'%s %s %s', last_name, first_name, middle_name),
FROM	Teachers, Disciplines, TeachersDisciplinesRelation
WHERE	teacher = teacher_id
AND		discipline = discipline_id