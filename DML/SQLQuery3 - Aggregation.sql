--SQLQuery3 - Aggregation.sql
USE P_418_Import

--SELECT
--		group_name		AS		N'Группа',
--		COUNT(stud_id)	AS		N'Количество студентов'
--FROM Students, Groups
--WHERE [group] = group_id
--GROUP BY group_name;

SELECT
			[Направление обучения]	=	direction_name,
			[Количество групп]		=	COUNT(group_id),
			[Количество студентов]  =	COUNT(stud_id)
FROM		Students, Groups, Directions
WHERE		direction	= direction_id
AND			[group]		= group_id
GROUP BY direction_name
ORDER BY [Количество групп]

SELECT
			[Направление обучения]	=	direction_name,
			[Количество групп]		=	(SELECT COUNT(group_id) FROM Groups WHERE direction = direction_id),
			[Количество студентов]	=
			(
				SELECT COUNT(stud_id)
				FROM Students, Groups
				WHERE [group] = group_id
				AND direction = direction_id
				
			)
FROM		Directions
--WHERE		direction = direction_id 
--GROUP BY direction_name, direction_id, direction, group_id
--ORDER BY [Количество групп]
;