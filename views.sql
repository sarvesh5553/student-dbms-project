-- Views
USE student_dbms;

CREATE OR REPLACE VIEW v_student_courses AS
SELECT s.student_id, CONCAT(s.first_name,' ',s.last_name) AS student_name,
       c.course_code, c.course_name, e.semester
FROM Students s
JOIN Enrollments e ON e.student_id = s.student_id
JOIN Courses c ON c.course_id = e.course_id;

CREATE OR REPLACE VIEW v_student_avg_marks AS
SELECT s.student_id,
       CONCAT(s.first_name,' ',s.last_name) AS student_name,
       ROUND(AVG(m.marks_obtained),2) AS avg_marks
FROM Students s
JOIN Enrollments e ON e.student_id = s.student_id
JOIN Marks m ON m.enrollment_id = e.enrollment_id
GROUP BY s.student_id, student_name;

CREATE OR REPLACE VIEW v_attendance_pct AS
SELECT s.student_id, CONCAT(s.first_name,' ',s.last_name) AS student_name,
       c.course_code, c.course_name,
       ROUND(SUM(CASE WHEN a.status='Present' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS attendance_pct
FROM Students s
JOIN Enrollments e ON e.student_id = s.student_id
JOIN Courses c ON c.course_id = e.course_id
JOIN Attendance a ON a.enrollment_id = e.enrollment_id
GROUP BY s.student_id, student_name, c.course_code, c.course_name;
