-- List all students enrolled in Database Systems.  
SELECT s.student_id, s.name, e.course_id 
FROM students s JOIN enrollment e 
ON s.student_id=e.student_id 
WHERE e.course_id=1;

-- Display student names with their enrolled courses.  
SELECT s.name, c.course_name 
FROM students s JOIN enrollment e ON s.student_id=e.student_id
JOIN courses c ON c.course_id=e.course_id;

-- Count total students enrolled in each course.
SELECT c.course_name,
COUNT(e.student_id) AS total_students
FROM courses c
JOIN enrollment e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- Display examination marks with student name and course name.  
SELECT s.name, c.course_name, r.marks, r.grade
FROM students s JOIN results r ON s.student_id=r.student_id
JOIN exams e ON r.exam_id=e.exam_id
JOIN courses c ON e.course_id=c.course_id;

-- Display students who have not enrolled in any course.  
SELECT name
FROM students
WHERE student_id NOT IN (
SELECT student_id
FROM enrollment
);

-- Display courses that have no students enrolled.  
SELECT course_name
FROM courses
WHERE course_id NOT IN (
SELECT course_id
FROM enrollment
);

-- Display courses where no examinations have been conducted.  
SELECT course_name
FROM courses
WHERE course_id NOT IN (
SELECT course_id
FROM exams
);
