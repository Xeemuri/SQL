--SQLQuery2 - GetLastLearningdDate.sql
USE P_418_Import;
GO
CREATE FUNCTION GetLastLearningDate(@group_name		AS NVARCHAR(10)) RETURNS DATE
AS
BEGIN
	DECLARE @group AS INT	=	(SELECT group_id FROM Groups WHERE group_name= @group_name);
	RETURN (SELECT MAX([date]) FROM Schedule WHERE [group] = @group);
END