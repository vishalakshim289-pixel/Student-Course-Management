-- Display students who have enrolled in more than two courses.  DONE
SELECT name
FROM students
WHERE student_id IN (
SELECT student_id
FROM enrollment
GROUP BY student_id
HAVING COUNT(course_id) > 2
);

-- Find the highest marks scored in each examination.
SELECT exam_id, MAX(marks) AS highest_marks
FROM results
GROUP BY exam_id;

-- Find the average marks for each course.
SELECT exam_id, ROUND(AVG(marks),2) AS Average_marks
FROM results
GROUP BY exam_id;

-- Find the lowest marks scored in each course.
SELECT exam_id, MIN(marks) AS lowest_marks
FROM results
GROUP BY exam_id;

-- Calculate total marks obtained by each student.
SELECT student_id, SUM(marks) AS Total_marks
FROM results
GROUP BY student_id;

-- Count students who received grade A.
SELECT COUNT(DISTINCT student_id) AS total_students
FROM results
WHERE grade = 'A';

-- Calculate course-wise enrollment percentages.
SELECT c.course_name,
ROUND((COUNT(e.course_id) /
(SELECT COUNT(*) FROM enrollment)) * 100,2)
AS Course_wise_percentage
FROM enrollment e
JOIN courses c
ON e.course_id = c.course_id
GROUP BY e.course_id, c.course_id;

-- Find the course with the highest average marks.
SELECT c.course_name,
ROUND(AVG(r.marks),2) AS Average_marks
FROM courses c
JOIN exams e
ON c.course_id = e.course_id
JOIN results r
ON e.exam_id = r.exam_id
GROUP BY e.course_id, c.course_name
ORDER BY Average_marks DESC
LIMIT 1;

-- Find the student with the most enrollments.
WITH most_enrollments AS (
SELECT student_id,
COUNT(course_id) AS course_count
FROM enrollment
GROUP BY student_id
)
SELECT s.name, me.course_count
FROM students s
JOIN most_enrollments me
ON s.student_id = me.student_id
ORDER BY me.course_count DESC
LIMIT 1;

-- Find students who scored above the overall average marks.
SELECT DISTINCT s.student_id, s.name
FROM students s
JOIN results r
ON s.student_id = r.student_id
WHERE r.marks > (SELECT AVG(marks) FROM results);

-- Find students who scored more than the average marks in their respective courses.
SELECT s.name, c.course_name, r.marks
FROM students s
JOIN results r ON s.student_id = r.student_id
JOIN exams e ON r.exam_id = e.exam_id
JOIN courses c ON e.course_id = c.course_id
WHERE r.marks > (
SELECT AVG(r2.marks)
FROM results r2
JOIN exams e2 ON r2.exam_id = e2.exam_id
WHERE e2.course_id = e.course_id
);

-- Find the second-highest scoring student.
SELECT s.name, SUM(r.marks) AS total_marks
FROM students s
JOIN results r
ON s.student_id = r.student_id
GROUP BY s.student_id
ORDER BY total_marks DESC
LIMIT 1 OFFSET 1;
