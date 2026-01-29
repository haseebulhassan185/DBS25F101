use final_lms;

SELECT * FROM students;
SELECT * FROM teachers;
SELECT * FROM courses;
SELECT * FROM student_courses;
SELECT * FROM marks;
SELECT * FROM attendance;
SELECT * FROM fees;

SELECT * FROM view_student_courses;
SELECT * FROM view_teacher_courses;
SELECT * FROM view_marks;
SELECT * FROM view_attendance;
SELECT * FROM view_fees;

SELECT role FROM users 
WHERE login_id='std101' AND password='12345';

