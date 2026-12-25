--SQLQuery0 - CheckFunctions.sql
USE P_418_Import;

--PRINT dbo.GetStartDateFor(N'P_418');
--PRINT dbo.GetNextLearningDate(N'P_418', N'2026-12-18');

PRINT dbo.GetNewYearHolidaysStartDate(2026 );
PRINT dbo.GetSummerHolidaysStartDate(2021);
PRINT dbo.GetEasterDate(2025);
PRINT '--------------------------------'
PRINT dbo.GetHolidaysStartDate(2023, 'Новогодние праздники');
PRINT dbo.GetHolidaysStartDate(2023, '23 февраля');
PRINT dbo.GetHolidaysStartDate(2023, '8 марта');
PRINT dbo.GetHolidaysStartDate(2023, 'Пасха');
PRINT dbo.GetHolidaysStartDate(2023, 'Майские праздники');
PRINT dbo.GetHolidaysStartDate(2023, 'Летние каникулы');