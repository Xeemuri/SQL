--SQLQuery4 - SELECT Teachers and Disciplines.sql
USE P_418_Import





--SELECT 
--		[Преподаватель]			=	FORMATMESSAGE(N'%s %s %s', last_name, first_name, middle_name),
--		[Опыт преподавания]		=	CAST(DATEDIFF(HOUR, work_since, GETDATE())/365.25/24 AS INT),
--		[Количество дисциплин]	=	COUNT(discipline)
--FROM Teachers, TeachersDisciplinesRelation
--WHERE		teacher		=	teacher_id
--GROUP BY	last_name, first_name, middle_name, work_since


SELECT
		[Дисциплина]	=	discipline_name,
		[Количество преподавателей] = COUNT(teacher)
FROM	Disciplines, TeachersDisciplinesRelation
WHERE discipline = discipline_id
GROUP BY discipline_name
ORDER BY [Количество преподавателей] DESC
--SELECT
--		[Преподаватель]		=	FORMATMESSAGE(N'%s %s %s', last_name, first_name, middle_name)
--FROM	Teachers, Disciplines, TeachersDisciplinesRelation
--WHERE	teacher = teacher_id
--AND		discipline = discipline_id
--AND		discipline_name LIKE(N'%Windows%C++')

--SELECT
--		[Дисциплина]		=	discipline_name
--FROM	Teachers, Disciplines, TeachersDisciplinesRelation
--WHERE	teacher = teacher_id
--AND		discipline = discipline_id
--AND		last_name LIKE(N'Ковтун')
