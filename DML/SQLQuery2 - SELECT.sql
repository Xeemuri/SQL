--SQLQuery2 - SELECT.sql
USE P_418_Import

--SELECT
--	group_id AS N'ID',
--	group_name AS N'Группа',
--	direction_name AS N'Направление обучения'
--FROM Groups, Directions WHERE direction = direction_id

--SELECT
--last_name,first_name, middle_name, birth_date, group_name, direction_name

--FROM Students, Groups, Directions
--WHERE direction = direction_id AND [group] = group_id

SELECT 
		last_name + ' ' + first_name +  ' ' + middle_name AS N'Студент',
		birth_date		AS	N'Дата рождения',
		CONVERT(INT,DATEDIFF(HOUR, birth_date, GETDATE())/365.25/24)		AS N'Возраст',
		group_name		AS	N'Группа',
		direction_name	AS	N'Направление обучения'
FROM Students, Groups, Directions
WHERE direction = direction_id
AND [group] = group_id
AND CONVERT(INT,DATEDIFF(HOUR, birth_date, GETDATE())/365.25/24) BETWEEN 30 AND 40
--AND CONVERT(INT,DATEDIFF(HOUR, birth_date, GETDATE())/365.25/24) >= 30
--AND CONVERT(INT,DATEDIFF(HOUR, birth_date, GETDATE())/365.25/24) <= 40
ORDER BY	group_name DESC,last_name
;
--DESC - Descending (убывание)
--ASC - Ascending (возрастание)

