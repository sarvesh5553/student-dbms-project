-- Reports Pack
USE student_dbms;

-- Course-wise average marks
SELECT c.course_code, c.course_name, ROUND(AVG(m.marks_obtained),2) AS course_avg
FROM Courses c
JOIN Enrollments e ON e.course_id = c.course_id
JOIN Marks m ON m.enrollment_id = e.enrollment_id
GROUP BY c.course_code, c.course_name
ORDER BY course_avg DESC;

-- Attendance summary by course (Present count / total)
SELECT c.course_code, c.course_name,
       SUM(CASE WHEN a.status='Present' THEN 1 ELSE 0 END) AS present_count,
       COUNT(*) AS total_sessions,
       ROUND(SUM(CASE WHEN a.status='Present' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS attendance_pct
FROM Courses c
JOIN Enrollments e ON e.course_id = c.course_id
JOIN Attendance a ON a.enrollment_id = e.enrollment_id
GROUP BY c.course_code, c.course_name
ORDER BY attendance_pct DESC;

-- Monthly attendance trend for a student (id=1)
SELECT DATE_FORMAT(a.session_date,'%Y-%m') AS year_month,
       SUM(CASE WHEN a.status='Present' THEN 1 ELSE 0 END) AS present_days,
       COUNT(*) AS total_days
FROM Attendance a
JOIN Enrollments e ON e.enrollment_id = a.enrollment_id
WHERE e.student_id = 1
GROUP BY DATE_FORMAT(a.session_date,'%Y-%m')
ORDER BY year_month;
