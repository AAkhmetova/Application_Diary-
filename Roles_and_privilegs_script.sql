INSERT INTO "UserInfo".usertypes
	(usertype_name)
VALUES ('Ученик'),('Преподаватель'),('Администратор ОУ');

CREATE ROLE 'student' CONNECTION LIMIT 1;
CREATE ROLE 'teacher' CONNECTION LIMIT 1;
CREATE ROLE 'administrator' WITH CREATEROLE CONNECTION LIMIT 1; 

GRANT SELECT ON "ReportInfo".v_report_for_student TO 'student';

GRANT SELECT
	, INSERT
	, UPDATE  "ReportInfo".schedule(homework_task) 
			, "ReportInfo".homework(grade_hw)
			, "ReportInfo".groupreports(attendence_mark)
			, "ReportInfo".groupreports(grade_lesson)
ON "ReportInfo".schedule, "ReportInfo".homework, "ReportInfo".groupreports
TO 'teacher';

GRANT SELECT ON "ReportInfo".v_report_for_teacher TO 'teacher';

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
TO 'administrator';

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
TO 'administrator';

GRANT SELECT
	, INSERT
	, UPDATE  status
			, answer
ON "ReportInfo".appeals
TO 'administrator';
	

CREATE USER 'nastya' LOGIN WITH PASSWORD '123456' IN ROLE 'student';
CREATE USER 'anastasia' LOGIN WITH PASSWORD '234567' IN ROLE 'teacher'
CREATE ADMIN 'admin_1' LOGIN WITH PASSWORD 'qwerty1' IN ROLE 'administrator';

