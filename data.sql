-- Seed data
USE student_dbms;

INSERT INTO Teachers (name,email,phone) VALUES
('Dr. Ananya Mehta','ananya.mehta@univ.edu','9123456780'),
('Prof. Vivek Rao','vivek.rao@univ.edu','9123456781'),
('Dr. Kavita Iyer','kavita.iyer@univ.edu','9123456782');

INSERT INTO Students (first_name,last_name,dob,gender,email,phone,address) VALUES
('Amit','Sharma','2002-05-10','Male','amit@univ.edu','9000000001','Delhi'),
('Sneha','Patil','2001-08-21','Female','sneha@univ.edu','9000000002','Mumbai'),
('Rohan','Verma','2002-02-12','Male','rohan@univ.edu','9000000003','Pune'),
('Priya','Singh','2001-11-03','Female','priya@univ.edu','9000000004','Bengaluru');

INSERT INTO Courses (course_code,course_name,credits,teacher_id) VALUES
('DBS101','Database Systems',4,1),
('CNA201','Computer Networks',3,2),
('DSA102','Data Structures',4,3);

-- Enrollments for Sem-4
INSERT INTO Enrollments (student_id, course_id, semester) VALUES
(1,1,'Sem-4'), (1,2,'Sem-4'),
(2,1,'Sem-4'), (2,3,'Sem-4'),
(3,1,'Sem-4'), (3,2,'Sem-4'),
(4,3,'Sem-4');

-- Marks (Final)
INSERT INTO Marks (enrollment_id, assessment, marks_obtained) VALUES
(1,'Final',85),(2,'Final',76),
(3,'Final',91),(4,'Final',58),
(5,'Final',67),(6,'Final',49),
(7,'Final',88);

-- Attendance sample (5 sessions)
INSERT INTO Attendance (enrollment_id, session_date, status) VALUES
(1,'2025-08-01','Present'),(1,'2025-08-02','Absent'),(1,'2025-08-03','Present'),(1,'2025-08-04','Present'),(1,'2025-08-05','Present'),
(2,'2025-08-01','Present'),(2,'2025-08-02','Present'),(2,'2025-08-03','Absent'),(2,'2025-08-04','Present'),(2,'2025-08-05','Present'),
(3,'2025-08-01','Present'),(3,'2025-08-02','Present'),(3,'2025-08-03','Present'),(3,'2025-08-04','Present'),(3,'2025-08-05','Present');
