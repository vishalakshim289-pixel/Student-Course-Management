-- Find courses having more enrollments than the average course enrollment.
WITH course_count AS (
SELECT course_id, COUNT(*) AS total_students
FROM enrollment
GROUP BY course_id
)
SELECT c.course_name, cc.total_students
FROM courses c
JOIN course_count cc ON c.course_id = cc.course_id
WHERE cc.total_students > (
SELECT AVG(total_students) FROM course_count
);

-- Find students enrolled in both Database Systems and Python Programming.
SELECT s.name
FROM students s
JOIN enrollment e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name IN ('Database Systems', 'Python Programming')
GROUP BY s.student_id, s.name
HAVING COUNT(DISTINCT c.course_name) = 2;

-- Find students who have not appeared for any examination.
SELECT name
FROM students
WHERE student_id NOT IN (
SELECT student_id
FROM results
);

-- Rank students based on their marks.
WITH total_marks AS (
SELECT student_id,
SUM(marks) AS total_marks
FROM results
GROUP BY student_id
)
SELECT s.name, tm.total_marks,
RANK() OVER (ORDER BY tm.total_marks DESC) AS Rank_num
FROM students s
JOIN total_marks tm
ON s.student_id = tm.student_id;

-- Find the top 3 students in each course.
WITH course_ranks AS (
SELECT s.name, c.course_name, r.marks,
RANK() OVER (PARTITION BY c.course_id ORDER BY r.marks DESC) AS student_rank
FROM students s JOIN results r ON s.student_id = r.student_id
JOIN exams e ON r.exam_id = e.exam_id
JOIN courses c ON e.course_id = c.course_id
)
SELECT name, course_name, marks
FROM course_ranks
WHERE student_rank <= 3;
