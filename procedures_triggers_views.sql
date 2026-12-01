CREATE VIEW Student_Course_Details AS
SELECT s.student_id, s.name, c.course_name
FROM students s
JOIN enrollment e
ON s.student_id = e.student_id
JOIN courses c
ON e.course_id = c.course_id;

SELECT * FROM Student_Course_Details;

DELIMITER //
CREATE PROCEDURE Get_All_Students()
BEGIN
    SELECT * FROM students;
END //
DELIMITER ;

CALL Get_All_Students();

DELIMITER //
CREATE TRIGGER Before_Student_Delete
BEFORE DELETE ON students
FOR EACH ROW
BEGIN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Cannot delete student records!';
END //
DELIMITER ;

DELETE FROM students WHERE student_id = 1;