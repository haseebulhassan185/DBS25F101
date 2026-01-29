CREATE DATABASE Final_LMS;
use final_lms;

CREATE TABLE users (
 user_id INT PRIMARY KEY AUTO_INCREMENT,
 login_id VARCHAR(50) UNIQUE NOT NULL,
 password VARCHAR(100) NOT NULL,
 role VARCHAR(20) NOT NULL
);

CREATE TABLE students (
 student_id INT PRIMARY KEY AUTO_INCREMENT,
 name VARCHAR(50),
 email VARCHAR(50),
 department_id INT,
 user_id INT,
 FOREIGN KEY (department_id) REFERENCES departments(dept_id),
 FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE teachers (
 teacher_id INT PRIMARY KEY AUTO_INCREMENT,
 name VARCHAR(50),
 email VARCHAR(50),
 department_id INT,
 user_id INT,
 FOREIGN KEY (department_id) REFERENCES departments(dept_id),
 FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE admins (
 admin_id INT PRIMARY KEY AUTO_INCREMENT,
 name VARCHAR(50),
 user_id INT,
 FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE departments (
 dept_id INT PRIMARY KEY AUTO_INCREMENT,
 dept_name VARCHAR(50)
);

CREATE TABLE courses (
 course_id INT PRIMARY KEY AUTO_INCREMENT,
 course_name VARCHAR(50),
 dept_id INT,
 FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE teacher_courses (
 id INT PRIMARY KEY AUTO_INCREMENT,
 teacher_id INT,
 course_id INT,
 FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id),
 FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE student_courses (
 id INT PRIMARY KEY AUTO_INCREMENT,
 student_id INT,
 course_id INT,
 FOREIGN KEY (student_id) REFERENCES students(student_id),
 FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE marks (
 id INT PRIMARY KEY AUTO_INCREMENT,
 student_id INT,
 course_id INT,
 marks INT,
 FOREIGN KEY (student_id) REFERENCES students(student_id),
 FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE attendance (
 id INT PRIMARY KEY AUTO_INCREMENT,
 student_id INT,
 course_id INT,
 status VARCHAR(10)
);

CREATE TABLE fees (
 fee_id INT PRIMARY KEY AUTO_INCREMENT,
 student_id INT,
 semester VARCHAR(20),
 total_fee INT,
 paid_fee INT,
 remaining_fee INT,
 FOREIGN KEY (student_id) REFERENCES students(student_id)
);

CREATE TABLE semesters (
 sem_id INT PRIMARY KEY AUTO_INCREMENT,
 sem_name VARCHAR(20)
);

CREATE TABLE sessions (
 session_id INT PRIMARY KEY AUTO_INCREMENT,
 session_name VARCHAR(20)
);

CREATE TABLE login_logs (
 log_id INT PRIMARY KEY AUTO_INCREMENT,
 login_id VARCHAR(50),
 login_time DATETIME
);

CREATE TABLE error_logs (
 error_id INT PRIMARY KEY AUTO_INCREMENT,
 error_message VARCHAR(100),
 error_time DATETIME
);

DELIMITER $$

CREATE PROCEDURE add_student(
 IN sname VARCHAR(50),
 IN semail VARCHAR(50),
 IN dept_id INT,
 IN login VARCHAR(50),
 IN pass VARCHAR(50)
)
BEGIN
 INSERT INTO users(login_id,password,role)
 VALUES(login,pass,'student');

 INSERT INTO students(name,email,department_id,user_id)
 VALUES(sname,semail,dept_id,LAST_INSERT_ID());
END $$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE add_teacher(
 IN tname VARCHAR(50),
 IN temail VARCHAR(50),
 IN dept_id INT,
 IN login VARCHAR(50),
 IN pass VARCHAR(50)
)
BEGIN
 INSERT INTO users(login_id,password,role)
 VALUES(login,pass,'teacher');

 INSERT INTO teachers(name,email,department_id,user_id)
 VALUES(tname,temail,dept_id,LAST_INSERT_ID());
END $$

DELIMITER ;

DELIMITER $$
CREATE PROCEDURE add_marks(
 IN sid INT,
 IN cid INT,
 IN m INT
)
BEGIN
 INSERT INTO marks(student_id,course_id,marks)
 VALUES(sid,cid,m);
END $$
DELIMITER ;

DELIMITER $$
CREATE TRIGGER trg_check_marks
BEFORE INSERT ON marks
FOR EACH ROW
IF NEW.marks < 0 THEN
 SIGNAL SQLSTATE '45000'
 SET MESSAGE_TEXT = 'Marks cannot be negative';
END IF;
END $$
DELIMITER ;

DELIMITER $$
CREATE TRIGGER trg_fee_remaining
BEFORE INSERT ON fees
FOR EACH ROW
SET NEW.remaining_fee = NEW.total_fee - NEW.paid_fee;
END $$
DELIMITER ;

CREATE VIEW view_student_courses AS
SELECT students.name, courses.course_name
FROM students
JOIN student_courses USING(student_id)
JOIN courses USING(course_id);

CREATE VIEW view_teacher_courses AS
SELECT teachers.name, courses.course_name
FROM teachers
JOIN teacher_courses USING(teacher_id)
JOIN courses USING(course_id);

CREATE VIEW view_marks AS
SELECT students.name, courses.course_name, marks.marks
FROM marks
JOIN students USING(student_id)
JOIN courses USING(course_id);

CREATE VIEW view_attendance AS
SELECT students.name, courses.course_name, attendance.status
FROM attendance
JOIN students USING(student_id)
JOIN courses USING(course_id);

CREATE VIEW view_fees AS
SELECT students.name, fees.semester, fees.total_fee, fees.paid_fee, fees.remaining_fee
FROM students
JOIN fees USING(student_id);



INSERT INTO users(login_id,password,role) VALUES('std101','12345','student');
INSERT INTO users(login_id,password,role) VALUES('std102','12345','student');

INSERT INTO students(name,email,department_id,user_id) VALUES('Ali Khan','ali@gmail.com',1,1);
INSERT INTO students(name,email,department_id,user_id) VALUES('Sara Ahmed','sara@gmail.com',1,2);



