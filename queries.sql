-- Useful Queries
USE student_dbms;

-- 1) Students with courses
SELECT * FROM v_student_courses ORDER BY student_name, course_code;

-- 2) Average marks per student
SELECT * FROM v_student_avg_marks ORDER BY avg_marks DESC;

-- 3) Attendance % per student per course
SELECT * FROM v_attendance_pct ORDER BY attendance_pct DESC;

-- 4) Top 3 students per course (using window functions; MySQL 8+)
WITH ranked AS (
  SELECT c.course_code, c.course_name, s.student_id,
         CONCAT(s.first_name,' ',s.last_name) AS student_name,
         AVG(m.marks_obtained) AS avg_marks,
         DENSE_RANK() OVER (PARTITION BY c.course_id ORDER BY AVG(m.marks_obtained) DESC) AS rnk
  FROM Courses c
  JOIN Enrollments e ON e.course_id = c.course_id
  JOIN Students s ON s.student_id = e.student_id
  JOIN Marks m ON m.enrollment_id = e.enrollment_id
  GROUP BY c.course_code, c.course_name, s.student_id, student_name
)
SELECT * FROM ranked WHERE rnk <= 3 ORDER BY course_code, rnk, avg_marks DESC;

-- 5) Students at risk (avg < 50)
SELECT v.student_id, v.student_name, v.avg_marks
FROM v_student_avg_marks v
WHERE v.avg_marks < 50
ORDER BY v.avg_marks ASC;

-- 6) Report card via procedure
CALL sp_get_report_card(1);
