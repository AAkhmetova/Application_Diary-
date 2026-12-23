	
CREATE SCHEMA IF NOT EXISTS "UserInfo" AUTHORIZATION postgres;
CREATE SCHEMA IF NOT EXISTS "CourseInfo" AUTHORIZATION postgres;
CREATE SCHEMA IF NOT EXISTS "ReportInfo" AUTHORIZATION postgres;

CREATE TABLE IF NOT EXISTS "CourseInfo".course (
  course_id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL
, course_name VARCHAR (30) NOT NULL);

CREATE TABLE IF NOT EXISTS "CourseInfo".specialization (
  spec_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL
, spec_name VARCHAR(30) NOT NULL
, spec_code VARCHAR(30) NOT NULL);

CREATE TABLE IF NOT EXISTS "CourseInfo".edu_programm (
  programm_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL
, programm_name VARCHAR(30) NOT NULL
, spec_code INTEGER NOT NULL);

ALTER TABLE IF EXISTS "CourseInfo".edu_programm
ADD CONSTRAINT fk_specialization_code FOREIGN KEY (spec_code) REFERENCES "CourseInfo".specialization(spec_id);

CREATE TABLE IF NOT EXISTS "CourseInfo".edu_group (
  group_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL
, group_name VARCHAR(10) UNIQUE NOT NULL  
, programm_code INTEGER NOT NULL
, spec_code INTEGER  NOT NULL
, course_code INTEGER NOT NULL);

ALTER TABLE IF EXISTS "CourseInfo".edu_group
ADD CONSTRAINT fk_programm_code FOREIGN KEY (programm_code) REFERENCES "CourseInfo".edu_programm(programm_id),
ADD CONSTRAINT fk_specialization_code FOREIGN KEY (spec_code) REFERENCES "CourseInfo".specialization(spec_id),
ADD CONSTRAINT fk_course_code FOREIGN KEY (course_code) REFERENCES "CourseInfo".course(course_id);

CREATE TABLE IF NOT EXISTS "UserInfo".usertypes (
  usertype_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL
, usertype_name VARCHAR(30) NOT NULL);

CREATE TABLE IF NOT EXISTS "UserInfo".users (
  user_idc INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL
, usertype_code INTEGER NOT NULL
, lastname VARCHAR(30) NOT NULL
, firstname VARCHAR(30) NOT NULL
, other_initials VARCHAR(30)
, email VARCHAR(30) NOT NULL);

ALTER TABLE IF EXISTS "UserInfo".users
ADD CONSTRAINT fk_type_code FOREIGN KEY (usertype_code) REFERENCES "UserInfo".usertypes(usertype_id);


CREATE TABLE IF NOT EXISTS "UserInfo".students (
  student_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL
, user_code INTEGER NOT NULL
, programm_code INTEGER NOT NULL
, group_code INTEGER NOT NULL
, contract VARCHAR(30) UNIQUE NOT NULL);

ALTER TABLE IF EXISTS "UserInfo".students
  ADD CONSTRAINT fk_user_code FOREIGN KEY (user_code) REFERENCES "UserInfo".users(user_idc)
, ADD CONSTRAINT fk_programm_code FOREIGN KEY (programm_code) REFERENCES "CourseInfo".edu_programm(programm_id)
, ADD CONSTRAINT fk_group_code FOREIGN KEY (group_code) REFERENCES "CourseInfo".edu_group(group_id);

CREATE TABLE IF NOT EXISTS "UserInfo".teachers (
  teacher_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL
, user_code INTEGER NOT NULL);

ALTER TABLE IF EXISTS "UserInfo".teachers
ADD CONSTRAINT fk_user_code FOREIGN KEY (user_code) REFERENCES "UserInfo".usertypes(usertype_id);

CREATE TABLE IF NOT EXISTS "UserInfo".admins (
  admin_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL
, user_code INTEGER NOT NULL);

ALTER TABLE IF EXISTS "UserInfo".admins
ADD CONSTRAINT fk_user_code FOREIGN KEY (user_code) REFERENCES "UserInfo".usertypes(usertype_id);

CREATE TABLE IF NOT EXISTS "ReportInfo".exams (
  test_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL
, course_code  INTEGER NOT NULL
, group_code  INTEGER NOT NULL
, test_link VARCHAR(50) NOT NULL
, test_date DATE NOT NULL);

ALTER TABLE IF EXISTS "ReportInfo".exams
  ADD CONSTRAINT fk_course_code FOREIGN KEY (course_code) REFERENCES "CourseInfo".course(course_id)
, ADD CONSTRAINT fk_group_code FOREIGN KEY (group_code) REFERENCES "CourseInfo".edu_group(group_id);

CREATE TABLE IF NOT EXISTS "ReportInfo".testresults (
  result_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL
, test_code   INTEGER NOT NULL
, student_code INTEGER NOT NULL
, result_date_time TIMESTAMP(0) NOT NULL
, result_score NUMERIC(4,1));

ALTER TABLE IF EXISTS "ReportInfo".testresults
  ADD CONSTRAINT fk_test_code FOREIGN KEY (test_code) REFERENCES "ReportInfo".exams(test_id)
, ADD CONSTRAINT fk_student_code FOREIGN KEY (student_code) REFERENCES "UserInfo".students(student_id);


CREATE TABLE IF NOT EXISTS "ReportInfo".schedule (
  lesson_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL
, course INTEGER NOT NULL
, teacher_code INTEGER NOT NULL
, group_code INTEGER NOT NULL
, lesson_date DATE NOT NULL
, lesson_begining TIMESTAMP(0) NOT NULL
, homework_task VARCHAR(100) NOT NULL
, translation_link VARCHAR(50)
, material_link VARCHAR(50)
, test_code INTEGER);

ALTER TABLE IF EXISTS "ReportInfo".schedule
  ADD CONSTRAINT fk_course_code FOREIGN KEY (course) REFERENCES "CourseInfo".course(course_id)
, ADD CONSTRAINT fk_teacher_code FOREIGN KEY (teacher_code) REFERENCES "UserInfo".teachers(teacher_id)
, ADD CONSTRAINT fk_group_code FOREIGN KEY (group_code) REFERENCES "CourseInfo".edu_group(group_id)
, ADD CONSTRAINT fk_test_code FOREIGN KEY (test_code) REFERENCES "ReportInfo".exams(test_id);


CREATE TABLE IF NOT EXISTS "ReportInfo".homework (
  hw_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL
, lesson_code BIGINT NOT NULL
, teacher_code INTEGER NOT NULL
, student_code INTEGER NOT NULL
, hw_materials_link VARCHAR(50) NOT NULL
, hw_date TIMESTAMP(0) NOT NULL
, teachers_comments TEXT
, grade_hw VARCHAR(10));

ALTER TABLE IF EXISTS "ReportInfo".homework
  ADD CONSTRAINT fk_lesson_code FOREIGN KEY (lesson_code) REFERENCES "ReportInfo".schedule(lesson_id)
, ADD CONSTRAINT fk_teacher_code FOREIGN KEY (teacher_code) REFERENCES "UserInfo".teachers(teacher_id)
, ADD CONSTRAINT fk_student_code FOREIGN KEY (student_code) REFERENCES "UserInfo".students(student_id);

CREATE TABLE IF NOT EXISTS "ReportInfo".personalreports (
  student_code INTEGER NOT NULL
, lesson_code BIGINT NOT NULL
, homework_code BIGINT
, test_code INTEGER);

ALTER TABLE IF EXISTS "ReportInfo".personalreports
  ADD CONSTRAINT fk_student_code FOREIGN KEY (student_code) REFERENCES "UserInfo".students(student_id)
, ADD CONSTRAINT fk_lesson_code FOREIGN KEY (lesson_code) REFERENCES "ReportInfo".schedule(lesson_id)
, ADD CONSTRAINT fk_homework_code FOREIGN KEY (homework_code) REFERENCES "ReportInfo".homework(hw_id)
, ADD CONSTRAINT fk_test_code FOREIGN KEY (test_code) REFERENCES "ReportInfo".exams(test_id);

CREATE TABLE IF NOT EXISTS "ReportInfo".groupreports (
  record_number BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL
, course_code  INTEGER NOT NULL
, lesson_code BIGINT NOT NULL
, group_code INTEGER NOT NULL
, student_code INTEGER NOT NULL
, attendence_mark BOOLEAN NOT NULL
, grade_lesson VARCHAR(10)
, hw_code BIGINT
, test_code INTEGER);

ALTER TABLE IF EXISTS "ReportInfo".groupreports
  ADD CONSTRAINT fk_course_code FOREIGN KEY (course_code) REFERENCES "CourseInfo".course(course_id)
, ADD CONSTRAINT fk_lesson_code FOREIGN KEY (lesson_code) REFERENCES "ReportInfo".schedule(lesson_id)
, ADD CONSTRAINT fk_group_code FOREIGN KEY (group_code) REFERENCES "CourseInfo".edu_group(group_id)
, ADD CONSTRAINT fk_student_code FOREIGN KEY (student_code) REFERENCES "UserInfo".students(student_id)
, ADD CONSTRAINT fk_homework_code FOREIGN KEY (hw_code) REFERENCES "ReportInfo".homework(hw_id)
, ADD CONSTRAINT fk_test_code FOREIGN KEY (test_code) REFERENCES "ReportInfo".exams(test_id);

CREATE TABLE IF NOT EXISTS "ReportInfo".appeals (
  appeal_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY NOT NULL
, sender_code INTEGER NOT NULL
, sender_utcode INTEGER NOT NULL
, appeal_datetime TIMESTAMP(0) NOT NULL
, appeal_text TEXT NOT NULL
, admin_code INTEGER NOT NULL
, status VARCHAR(10) NOT NULL
, answer TEXT
, answer_datetime TIMESTAMP(0));

ALTER TABLE IF EXISTS "ReportInfo".appeals
  ADD CONSTRAINT fk_sender_code FOREIGN KEY (sender_code) REFERENCES "UserInfo".users(user_idc)
, ADD CONSTRAINT fk_sender_utcode FOREIGN KEY (sender_utcode) REFERENCES "UserInfo".usertypes(usertype_id)
, ADD CONSTRAINT fk_admin_code FOREIGN KEY (admin_code) REFERENCES "UserInfo".admins(admin_id);


CREATE VIEW "ReportInfo".v_report_for_student
AS SELECT 
	  co.course_name as "Название предмета"
	, sc.lesson_date as "Дата занятия"
	, gr.attendence_mark as "Посещение"
	, gr.grade_lesson as "Оценка за работу на занятии"
	, hw.grade_hw as "Оценка за домашнее задание"
	, tr.result_score as "Результат тестирования"
FROM "CourseInfo".course as co
JOIN "ReportInfo".schedule as sc
	ON sc.course = co.course_id
JOIN "ReportInfo".groupreports as gr
	ON gr.lesson_code = sc.lesson_id
JOIN "ReportInfo".homework as hw
	ON hw.lesson_code = gr.lesson_code
JOIN "ReportInfo".testresults as tr
	ON tr.test_code = gr.test_code
WHERE gr.student_code = (SELECT s.student_id
						FROM "UserInfo".students as s
						JOIN "UserInfo".users as u
							ON u.user_idc = s.user_code)
ORDER BY sc.lesson_date DESC;

CREATE VIEW "ReportInfo".v_report_for_teacher AS
WITH Student_name as (
SELECT CONCAT(u.lastname,' ',u.firstname,' ',u.other_initials) as student_name_full
		, st.student_id as student_id
FROM "UserInfo".users as u
JOIN "UserInfo".students as st
	ON st.user_code = u.user_idc)
SELECT 
	  c.course_name as "Название предмета"
	, eg.group_name as "Номер группы"
	, student_name_full as "Студент"
	, sc.lesson_date as "Дата занятия"
	, gr.attendence_mark as "Посещение"
	, gr.grade_lesson as "Оценка за работу на занятии"
	, hw.grade_hw as "Оценка за домашнее задание"
	, tr.result_score as "Результат тестирования"
FROM "CourseInfo".course as c
JOIN "ReportInfo".schedule as sc
	ON sc.course = c.course_id
JOIN "CourseInfo".edu_group as eg
	ON eg.group_id = sc.group_code
JOIN "ReportInfo".groupreports as gr
	ON gr.lesson_code = sc.lesson_id
JOIN Student_name
	ON Student_name.student_id = gr.student_code
JOIN "ReportInfo".homework as hw
	ON hw.lesson_code = sc.lesson_id
JOIN "UserInfo".students as st
	ON st.group_code = sc.group_code
JOIN "ReportInfo".testresults as tr
	ON tr.test_code = sc.test_code
WHERE sc.teacher_code = (SELECT t.teacher_id
						FROM "UserInfo".teachers as t 
						LIMIT 1)
ORDER BY sc.lesson_date DESC;

