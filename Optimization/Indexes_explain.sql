-- Create an index on student names
CREATE INDEX idx_student_name ON students(name);

-- Create an index on course names
CREATE INDEX idx_course_name ON courses(course_name);

-- Display indexes
SHOW INDEX FROM students;

-- Drop an index
DROP INDEX idx_student_name ON students;

-- Explain a student search query
EXPLAIN SELECT * FROM students WHERE name = 'Arjun';

-- Explain a JOIN query
EXPLAIN SELECT s.name, c.course_name
FROM students s JOIN enrollment e
ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;
