-- student table creation
CREATE TABLE student(stud_id serial PRIMARY KEY,stud_name VARCHAR(50),department VARCHAR(50),status VARCHAR(50));
-- insertion 
INSERT INTO public.student(stud_name,department,status) VALUES('Anju','IT','Active');
INSERT INTO public.student(stud_name,department,status) VALUES('Rahul','CSE','Active');
INSERT INTO public.student(stud_name,department,status) VALUES('Priya','ECE','Active');
INSERT INTO public.student(stud_name,department,status) VALUES('Amit','IT','Inactive');
SELECT * FROM public.student;
-- grades table creation
CREATE TABLE public.grades(grade_id INTEGER PRIMARY KEY,student_id INTEGER,subject VARCHAR(50),marks INTEGER,grade VARCHAR(5));
--insertion
INSERT INTO public.grades(grade_id, student_id, subject, marks, grade)VALUES(101, 1, 'SQL', 85, 'A'),(102, 2, 'SQL', 72, 'B'),(103, 3, 'SQL', 68, 'C'),(104, 4, 'SQL', 55, 'D'),(105, 5, 'SQL', 90, 'A');
SELECT * FROM public.grades;
-- attendance table creation
CREATE TABLE public.attendance (attendance_id INTEGER PRIMARY KEY,student_id INTEGER,total_classes INTEGER,attended_classes INTEGER,attendance_percentage INTEGER);
-- insertion
INSERT INTO public.attendance(attendance_id, student_id, total_classes, attended_classes, attendance_percentage)VALUES
(201, 1, 100, 82, 82),
(202, 2, 100, 76, 76),
(203, 3, 100, 70, 70),
(204, 4, 100, 60, 60),
(205, 5, 100, 90, 90);
SELECT * FROM public.attendance;
-- 3
UPDATE public.grades
SET grade = CASE 
WHEN marks >= 90 THEN 'A'
WHEN marks >= 75 THEN 'B'
WHEN marks >= 60 THEN 'C'
ELSE 'D'
END;
SELECT * FROM public.grades;
--4
DELETE  FROM public.student WHERE status = 'Inactive';
SELECT * FROM public.student;
--5
SELECT * FROM public.student s
JOIN public.attendance a ON s.stud_id =a. student_id WHERE a.attendance_percentage < 75;