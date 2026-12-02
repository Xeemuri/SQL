--SQLQuery2 - CREATE Teachers.sql

USE P_418_DDL;
CREATE TABLE Teachers
(
	teacher_id		INT			PRIMARY KEY			IDENTITY(1,1),
	last_name		NVARCHAR(50)	NOT NULL,
	first_name		NVARCHAR(50)	NOT NULL,
	middle_name		NVARCHAR(50)	NULL,
	birth_date		DATE			NOT NULL,
	work_since		DATE			NOT NULL,
	rate			INT				NOT NULL
);
