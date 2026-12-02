--SQLQuery3-CREATE DISCIPLINES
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

CREATE TABLE Disciplines
(
	discipline_id			SMALLINT				PRIMARY KEY,
	discipline_name			NVARCHAR(150)	NOT NULL,
	number_of_lessons		TINYINT			NOT NULL
);

CREATE TABLE TeacherDisciplinesRelation
(
	teacher		INT			CONSTRAINT FK_TDR_Teachers		FOREIGN KEY REFERENCES Teachers(teacher_id),
	discipline	SMALLINT	CONSTRAINT FK_TDR_Disciplines	FOREIGN	KEY	REFERENCES	Disciplines(discipline_id),
	PRIMARY KEY(teacher, discipline)
);

CREATE TABLE DisciplinesDirectionRelation
(
	discipline	SMALLINT,
	direction	TINYINT,
	PRIMARY KEY(discipline,direction),
	CONSTRAINT FK_DDR_Disciplines	FOREIGN KEY (discipline)	REFERENCES Disciplines(discipline_id),
	CONSTRAINT FK_DDR_Directions	FOREIGN KEY (direction)	REFERENCES Directions(direction_id)
);

CREATE TABLE RequiredDisciplines
(
	discipline			SMALLINT,
	required_discipline	SMALLINT,
	PRIMARY KEY(discipline, required_discipline),
	CONSTRAINT FK_RD_Discipline			 FOREIGN KEY (discipline)	REFERENCES Disciplines(discipline_id),
	CONSTRAINT FK_RD_Required_discipline FOREIGN KEY (required_discipline) REFERENCES Disciplines(discipline_id)
);

CREATE TABLE DependentDisciplines
(
	discipline				SMALLINT,
	dependent_discipline	SMALLINT,
	PRIMARY KEY(discipline,dependent_discipline),
	CONSTRAINT	FK_DD_Discipline		FOREIGN KEY (discipline)	REFERENCES Disciplines(discipline_id),
	CONSTRAINT FK_DD_Dependent_discipline FOREIGN KEY (dependent_discipline) REFERENCES Disciplines(discipline_id)
);

CREATE TABLE Schedule
(
	lesson_id		INT			PRIMARY KEY,
	[group]			INT			NOT NULL
	CONSTRAINT FK_Schedule_Groups		FOREIGN KEY		REFERENCES Groups(group_id),
	discipline		SMALLINT	NOT NULL
	CONSTRAINT	FK_Schedule_Disciplines FOREIGN KEY		REFERENCES Disciplines(discipline_id),
	teacher			INT			NOT NULL
	CONSTRAINT	FK_Schedule_Teachers	FOREIGN KEY		REFERENCES Teachers(teacher_id),
	[date]			DATE		NOT NULL,
	[time]			TIME		NOT NULL,
	spent			BIT			NOT NULL
);

CREATE TABLE Lessons
(
	lesson_id		INT			PRIMARY KEY,
	[group]			INT			NOT NULL
	CONSTRAINT FK_Lessons_Groups		FOREIGN KEY		REFERENCES Groups(group_id),
	discipline		SMALLINT	NOT NULL
	CONSTRAINT	FK_Lessons_Disciplines FOREIGN KEY		REFERENCES Disciplines(discipline_id),
	teacher			INT			NOT NULL
	CONSTRAINT	FK_Lessons_Teachers	FOREIGN KEY		REFERENCES Teachers(teacher_id),
	[date]			DATE		NOT NULL,
	[time]			TIME		NOT NULL,
	spent			BIT			NOT NULL
);

CREATE TABLE Attendance
(
	PRIMARY KEY(student, lesson),
	student		INT		CONSTRAINT	FK_Attendance_Students	FOREIGN KEY REFERENCES Students(student_id),
	lesson		INT		CONSTRAINT	FK_Attendance_Schedule	FOREIGN KEY REFERENCES Schedule(lesson_id),
	grade_1		TINYINT	CONSTRAINT	CK_Grade_1	CHECK	(grade_1 > 0 AND grade_1 <= 12),
	grade_2		TINYINT	CONSTRAINT	CK_Grade_2	CHECK	(grade_2 > 0 AND grade_2 <= 12)
	);

CREATE TABLE HomeWorks
(
	lesson				INT		PRIMARY KEY
	CONSTRAINT	FK_HomeWorks_Lessons	FOREIGN KEY	REFERENCES Schedule(lesson_id),
	[data]				VARBINARY(300),
	[URL]				NVARCHAR(512),
	days_to_complete	TINYINT		DEFAULT	10,
	CONSTRAINT CK_HW_DATA_URL CHECK ([data] != NULL OR [URL] != NULL)
);

CREATE TABLE HWresults
(
	student		INT		CONSTRAINT FK_HWR_Students	FOREIGN KEY	REFERENCES Students(student_id),
	home_work	INT		CONSTRAINT FK_HWR_Homeworks FOREIGN KEY REFERENCES HomeWorks(lesson),
	PRIMARY KEY(student, home_work),
	[data]		VARBINARY(MAX),
	[URL]		NVARCHAR(512),
	upload_time DATETIME2(0)	NOT NULL,
	grade		TINYINT			NOT NULL
	CONSTRAINT CK_HWR_Grade	CHECK (grade > 0 AND grade <= 12),
	CONSTRAINT HWR_data_URL	CHECK (grade > 0 AND grade <= 12)
);

CREATE TABLE Exams
(
	student		INT
	CONSTRAINT FK_Exams_Students	FOREIGN KEY	REFERENCES Students(student_id),
	teacher		INT 
	CONSTRAINT FK_Exams_Teachers	FOREIGN KEY	REFERENCES Teachers(teacher_id),
	discipline	SMALLINT
	CONSTRAINT FK_Exams_Disciplines	FOREIGN KEY	REFERENCES Disciplines(discipline_id),
	PRIMARY KEY(student, teacher, discipline),
	grade		TINYINT,
	CONSTRAINT CK_Exams_Grade	CHECK (grade > 0 AND grade <= 12),
	[date]		DATE,
);