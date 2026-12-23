--SQLQuery1 - GetStartDateFor.sql
USE P_418_Import;
GO

CREATE FUNCTION GetStartDateFor		(@group_name AS NVARCHAR(10))		RETURNS DATE
BEGIN
	RETURN (SELECT [start_date] FROM Groups WHERE group_name = @group_name );
END