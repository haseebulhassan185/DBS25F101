use final_lms;

INSERT INTO departments(dept_name)
VALUES ('Computer Science'),('Electrical'),('Business');

INSERT INTO users(login_id,password,role)
VALUES('admin1','admin123','admin');

INSERT INTO admins(name,user_id)
VALUES('System Admin',LAST_INSERT_ID());

CALL add_student('Ali Khan','ali@gmail.com',1,'std101','12345');
CALL add_student('Sara Ahmed','sara@gmail.com',1,'std102','12345');

CALL add_teacher('Prof Hamza','hamza@gmail.com',1,'tch201','abc123');

INSERT INTO courses(course_name,dept_id)
VALUES('Database Systems',1),
      ('Programming Fundamentals',1);

INSERT INTO teacher_courses(teacher_id,course_id)
VALUES(1,1);

INSERT INTO student_courses(student_id, course_id)
VALUES 
(2,1),
(3,1),
(4,1),
(5,1);


CALL add_marks(1,1,85);
CALL add_marks(2,1,78);

INSERT INTO attendance(student_id, course_id, status)
VALUES 
(2,1,'Present'),
(3,1,'Absent'),
(4,1,'Present'),
(5,1,'Present');

INSERT INTO marks(student_id, course_id, marks)
VALUES 
(2,1,85),
(3,1,78),
(4,1,90),
(5,1,88);


INSERT INTO fees(student_id, semester, total_fee, paid_fee)
VALUES
(2,'Spring 2026',50000,20000),
(3,'Spring 2026',50000,30000),
(4,'Spring 2026',50000,50000),
(5,'Spring 2026',50000,40000);



SELECT role FROM users
WHERE login_id=? AND password=?;
SELECT * FROM students;
SELECT * FROM courses;

INSERT INTO courses(course_name, dept_id) VALUES('Database Systems',1);



