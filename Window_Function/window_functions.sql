-- Assign ROW_NUMBER to students based on marks.
SELECT s.name, r.marks,
ROW_NUMBER() OVER (ORDER BY r.marks DESC) AS Row_num
FROM students s JOIN results r
ON s.student_id = r.student_id;

-- Use DENSE_RANK to identify students with equal marks.
WITH total_marks AS (
SELECT student_id,
SUM(marks) AS total_marks
FROM results
GROUP BY student_id
)
SELECT s.name, tm.total_marks,
DENSE_RANK() OVER (ORDER BY tm.total_marks DESC) AS Rank_num
FROM students s
JOIN total_marks tm
ON s.student_id = tm.student_id;

-- Use LAG to compare current and previous examination marks.
SELECT s.name, r.exam_id, r.marks,
LAG(r.marks) OVER (
PARTITION BY s.student_id
ORDER BY r.exam_id) AS previous_marks
FROM students s
JOIN results r
ON s.student_id = r.student_id;

-- Use LEAD to display the next examination marks.
SELECT s.name, r.exam_id, r.marks,
LEAD(r.marks) OVER (
PARTITION BY s.student_id
ORDER BY r.exam_id) AS Next_examination_marks
FROM students s
JOIN results r
ON s.student_id = r.student_id;

-- Divide students into 4 performance groups using NTILE(4).
WITH total_marks AS (
SELECT student_id,
SUM(marks) AS total_marks
FROM results
GROUP BY student_id
)
SELECT s.name, tm.total_marks,
NTILE(4) OVER (ORDER BY tm.total_marks DESC) AS ntile_group
FROM students s
JOIN total_marks tm
ON s.student_id = tm.student_id;

-- Calculate cumulative average marks using AVG() OVER().
SELECT student_id, exam_id, marks,
ROUND(AVG(marks) OVER (ORDER BY exam_id
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW), 2) AS cumulative_avg
FROM results;
