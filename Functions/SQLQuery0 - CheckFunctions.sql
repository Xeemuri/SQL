--SQLQuery0 - CheckFunctions.sql
USE P_418_Import;

--PRINT dbo.GetStartDateFor(N'P_418');
--PRINT dbo.GetNextLearningDate(N'P_418', N'2026-12-18');

PRINT dbo.GetNewYearHolidaysStartDate(2026 );
PRINT dbo.GetSummerHolidaysStartDate(2023);