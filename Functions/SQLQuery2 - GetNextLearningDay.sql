--SQLQuery2 - GetNextLearningDay.sql
SET DATEFIRST 1;
USE P_418_Import;
GO

ALTER FUNCTION GetNextLearningDay
(
	@group_name	AS	NVARCHAR(10),
	@date		AS	DATE	=	N'1900-01-01'
)RETURNS TINYINT
AS
BEGIN
	DECLARE @group_id		AS	INT		=	(SELECT group_id		FROM Groups		WHERE group_name=@group_name);
	DECLARE @learning_days	AS	TINYINT	=	(SELECT learning_days	FROM Groups		WHERE group_name=@group_name);
	DECLARE @last_date		AS	DATE	=	IIF
	(
		@date != N'1900-01-01',
		@date,
		(SELECT MAX([date])		FROM Schedule	WHERE [group]=@group_id)
	);
	DECLARE @last_day		AS	TINYINT	=	DATEPART(WEEKDAY, @last_date);
	DECLARE @next_day		AS	TINYINT	=	0;

	DECLARE @day			AS	TINYINT	=	@last_day;
	WHILE	@day <= 14
	BEGIN
		SET	@day	=	@day+1;
		--IF LEFT_SHIFT(1, @day%7)&@learning_days != 0 BREAK;
		IF (POWER(2, @day%7-1)&@learning_days) != 0 BREAK;
	END
	RETURN @day%7;
END