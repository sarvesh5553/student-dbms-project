-- Procedures & Triggers
USE student_dbms;

DELIMITER //
CREATE OR REPLACE PROCEDURE sp_get_report_card(IN p_student_id INT)
BEGIN
  SELECT s.student_id, CONCAT(s.first_name,' ',s.last_name) AS student_name,
         c.course_code, c.course_name, m.assessment, m.marks_obtained, 
         COALESCE(m.grade, fn_grade(m.marks_obtained)) AS final_grade
  FROM Students s
  JOIN Enrollments e ON e.student_id = s.student_id
  JOIN Courses c ON c.course_id = e.course_id
  LEFT JOIN Marks m ON m.enrollment_id = e.enrollment_id
  WHERE s.student_id = p_student_id
  ORDER BY c.course_code, m.assessment;
END //
DELIMITER ;

DELIMITER //
CREATE OR REPLACE PROCEDURE sp_enroll_student(
  IN p_student_id INT, IN p_course_id INT, IN p_semester VARCHAR(20)
)
BEGIN
  INSERT INTO Enrollments(student_id, course_id, semester)
  VALUES (p_student_id, p_course_id, p_semester);
END //
DELIMITER ;

-- Trigger: auto grade on insert/update
DELIMITER //
CREATE TRIGGER trg_marks_autograde_bi
BEFORE INSERT ON Marks FOR EACH ROW
BEGIN
  SET NEW.grade = fn_grade(NEW.marks_obtained);
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER trg_marks_autograde_bu
BEFORE UPDATE ON Marks FOR EACH ROW
BEGIN
  IF NEW.marks_obtained <> OLD.marks_obtained THEN
    SET NEW.grade = fn_grade(NEW.marks_obtained);
  END IF;
END //
DELIMITER ;

-- Trigger: audit marks changes
DELIMITER //
CREATE TRIGGER trg_marks_audit_au
AFTER UPDATE ON Marks FOR EACH ROW
BEGIN
  IF NEW.marks_obtained <> OLD.marks_obtained THEN
    INSERT INTO Marks_Audit(mark_id, old_marks, new_marks, changed_by)
    VALUES (OLD.mark_id, OLD.marks_obtained, NEW.marks_obtained, USER());
  END IF;
END //
DELIMITER ;
