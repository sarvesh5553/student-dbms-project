-- Student DBMS - Schema (MySQL 8+)
-- Create database
CREATE DATABASE IF NOT EXISTS student_dbms;
USE student_dbms;

-- Drop tables if re-running
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS Attendance_Audit;
DROP TABLE IF EXISTS Marks_Audit;
DROP TABLE IF EXISTS Attendance;
DROP TABLE IF EXISTS Marks;
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Teachers;
DROP TABLE IF EXISTS Students;
SET FOREIGN_KEY_CHECKS = 1;

-- Core tables
CREATE TABLE Students (
  student_id INT PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(50) NOT NULL,
  last_name  VARCHAR(50) NOT NULL,
  dob DATE NOT NULL,
  gender ENUM('Male','Female','Other') NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  phone VARCHAR(20) NOT NULL UNIQUE,
  address VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE Teachers (
  teacher_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  phone VARCHAR(20) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE Courses (
  course_id INT PRIMARY KEY AUTO_INCREMENT,
  course_code VARCHAR(20) NOT NULL UNIQUE,
  course_name VARCHAR(120) NOT NULL,
  credits TINYINT NOT NULL CHECK (credits BETWEEN 1 AND 6),
  teacher_id INT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_courses_teacher FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Enrollments (
  enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
  student_id INT NOT NULL,
  course_id INT NOT NULL,
  semester VARCHAR(20) NOT NULL,
  enrolled_on DATE NOT NULL DEFAULT (CURRENT_DATE),
  UNIQUE KEY uk_student_course_sem (student_id, course_id, semester),
  CONSTRAINT fk_enr_student FOREIGN KEY (student_id) REFERENCES Students(student_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_enr_course FOREIGN KEY (course_id) REFERENCES Courses(course_id)
    ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Marks (
  mark_id INT PRIMARY KEY AUTO_INCREMENT,
  enrollment_id INT NOT NULL,
  assessment VARCHAR(40) NOT NULL DEFAULT 'Final',
  marks_obtained DECIMAL(5,2) NOT NULL CHECK (marks_obtained BETWEEN 0 AND 100),
  grade VARCHAR(2),
  graded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_marks_enr FOREIGN KEY (enrollment_id) REFERENCES Enrollments(enrollment_id)
    ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Attendance (
  attendance_id INT PRIMARY KEY AUTO_INCREMENT,
  enrollment_id INT NOT NULL,
  session_date DATE NOT NULL,
  status ENUM('Present','Absent') NOT NULL,
  taken_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uk_att_unique (enrollment_id, session_date),
  CONSTRAINT fk_att_enr FOREIGN KEY (enrollment_id) REFERENCES Enrollments(enrollment_id)
    ON UPDATE CASCADE ON DELETE CASCADE
);

-- Audit tables
CREATE TABLE Marks_Audit (
  audit_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  mark_id INT NOT NULL,
  old_marks DECIMAL(5,2),
  new_marks DECIMAL(5,2),
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  changed_by VARCHAR(100) DEFAULT 'system'
);

CREATE TABLE Attendance_Audit (
  audit_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  attendance_id INT NOT NULL,
  old_status ENUM('Present','Absent'),
  new_status ENUM('Present','Absent'),
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  changed_by VARCHAR(100) DEFAULT 'system'
);

-- Helpful indexes
CREATE INDEX idx_students_name ON Students(last_name, first_name);
CREATE INDEX idx_courses_teacher ON Courses(teacher_id);
CREATE INDEX idx_enr_student ON Enrollments(student_id);
CREATE INDEX idx_enr_course ON Enrollments(course_id);
CREATE INDEX idx_marks_enr ON Marks(enrollment_id);
CREATE INDEX idx_att_enr ON Attendance(enrollment_id);
