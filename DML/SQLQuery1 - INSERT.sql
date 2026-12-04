--SQLQuery1 - INSERT.sql

USE P_418_DDL_ALL_IN_ONE

--INSERT Directions
--		(direction_id, direction_name)
--VALUES	(1, N'Разработка программного обеспечения'),
--		(2, N'Сетевые технологии и системное администрирование'),
--		(3,N'Компьютерная графика и дизайн'),
--		(4,N'Разработка настольных приложений'),
--		(5,N'C++ разработка'),
--		(6,N'Java development'),
--		(7,N'Разработка мобильных приложений'),
--		(8,N'Game Dev')
--;

--SELECT * FROM Directions

INSERT Groups
		(group_name, [start_date], start_time, learning_days, direction)
VALUES
		(N'SPU_411', N'2024-03-03', N'9:00', 32, 1),
		(N'PV_521', N'2025-01-20', N'10:00', 21, 1),
		(N'P_418', N'2025-03-03', N'10:00', 21, 1),
		(N'P_421', N'2025-11-04', N'14:00', 42, 1),
		(N'PV_522', N'2025-12-09', N'18:30', 42, 1),
		(N'S_418', N'2025-03-03', N'10:00', 21, 1),
		(N'D_418', N'2025-03-03', N'10:00', 21, 1)
;

SELECT * FROM Groups;