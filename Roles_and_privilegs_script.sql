CREATE ROLE student CONNECTION LIMIT 1;
CREATE ROLE teacher CONNECTION LIMIT 1;
CREATE ROLE administrator WITH CREATEROLE CONNECTION LIMIT 1; 

GRANT SELECT ON "ReportInfo".v_report_for_student TO student;

GRANT SELECT
	, INSERT
	, UPDATE  (homework_task) 
ON "ReportInfo".schedule
TO teacher;

GRANT SELECT
	, INSERT
	, UPDATE  (grade_hw) 
ON "ReportInfo".homework
TO teacher;

GRANT SELECT
	, INSERT
	, UPDATE (attendence_mark
			, grade_lesson)
ON "ReportInfo".groupreports
TO teacher;

GRANT SELECT ON "ReportInfo".v_report_for_teacher TO teacher;

GRANT SELECT
	, INSERT
	, UPDATE
	, DELETE 
ON "CourseInfo".edu_group
 , "UserInfo".students
 , "ReportInfo".exams
 , "ReportInfo".schedule
 , "ReportInfo".personalreports
 , "ReportInfo".groupreports
TO administrator;

GRANT SELECT 
ON "CourseInfo".course
 , "CourseInfo".specialization
 , "CourseInfo".edu_programm
 , "UserInfo".users
 , "UserInfo".teachers
 , "UserInfo".admins
 , "ReportInfo".testresults
 , "ReportInfo".homework
 , "ReportInfo".v_report_for_student
 , "ReportInfo".v_report_for_teacher
TO administrator;

GRANT SELECT
	, INSERT
	, UPDATE (status
			, answer)
ON "ReportInfo".appeals
TO administrator;
	

CREATE USER nastya LOGIN PASSWORD '123456a' IN ROLE student;
CREATE USER anastasia LOGIN PASSWORD '234567b' IN ROLE teacher;
CREATE USER admin_1 LOGIN PASSWORD 'qwerty1' IN ROLE administrator;

CREATE USER admin_2 LOGIN PASSWORD 'asdf3' IN ROLE administrator;
