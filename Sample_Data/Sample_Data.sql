INSERT INTO students
(name, age, gender, email, city, admission_date)
VALUES
('Arjun', 20, 'Male', 'arjun@gmail.com', 'Bangalore', '2024-01-10'),
('Amrutha', 21, 'Female', 'amrutha@gmail.com', 'Mysore', '2024-01-12'),
('Ravi', 22, 'Male', 'ravi@gmail.com', 'Hubli', '2024-01-15'),
('Divya', 20, 'Female', 'divya@gmail.com', 'Bangalore', '2024-01-18'),
('Kiran', 23, 'Male', 'kiran@gmail.com', 'Mangalore', '2024-01-20'),
('Sneha', 21, 'Female', 'sneha@gmail.com', 'Dharwad', '2024-01-22'),
('Rahul', 22, 'Male', 'rahul@gmail.com', 'Belgaum', '2024-02-01'),
('Pooja', 20, 'Female', 'pooja@gmail.com', 'Bangalore', '2024-02-05'),
('Vikram', 24, 'Male', 'vikram@gmail.com', 'Mysore', '2024-02-08'),
('Ananya', 21, 'Female', 'ananya@gmail.com', 'Hubli', '2024-02-10'),
('Suresh', 23, 'Male', 'suresh@gmail.com', 'Davangere', '2024-02-12'),
('Meghana', 20, 'Female', 'meghana@gmail.com', 'Bangalore', '2024-02-15'),
('Ajay', 22, 'Male', 'ajay@gmail.com', 'Mangalore', '2024-02-18'),
('Kavya', 21, 'Female', 'kavya@gmail.com', 'Tumkur', '2024-02-20'),
('Manoj', 24, 'Male', 'manoj@gmail.com', 'Mysore', '2024-03-01'),
('Priya', 20, 'Female', 'priya@gmail.com', 'Bangalore', '2024-03-05'),
('Nikhil', 22, 'Male', 'nikhil@gmail.com', 'Hubli', '2024-03-08'),
('Aishwarya', 21, 'Female', 'aishwarya@gmail.com', 'Dharwad', '2024-03-10'),
('Deepak', 23, 'Male', 'deepak@gmail.com', 'Belgaum', '2024-03-12'),
('Snehal', 20, 'Female', 'snehal@gmail.com', 'Bangalore', '2024-03-15');

B. Courses – 8 records

INSERT INTO courses
(course_name, credits, course_fee)
VALUES
('Database Systems', 4, 12000),
('Python Programming', 3, 10000),
('Statistics', 4, 11000),
('Machine Learning', 5, 18000),
('Data Analytics', 4, 15000),
('Web Development', 3, 13000),
('Artificial Intelligence', 5, 20000),
('Cloud Computing', 4, 16000);

C. Enrollment – 40 records
INSERT INTO enrollment
(student_id, course_id, enroll_date)
VALUES
(1,1,'2024-01-15'),
(1,2,'2024-01-16'),
(1,5,'2024-01-18'),
(2,1,'2024-01-15'),
(2,3,'2024-01-20'),
(2,5,'2024-01-22'),
(3,2,'2024-01-20'),
(3,3,'2024-01-21'),
(4,1,'2024-01-22'),
(4,4,'2024-01-23'),
(4,5,'2024-01-25'),
(5,2,'2024-01-25'),
(5,6,'2024-01-26'),
(6,1,'2024-02-01'),
(6,3,'2024-02-02'),
(6,7,'2024-02-03'),
(7,2,'2024-02-05'),
(7,4,'2024-02-06'),
(8,1,'2024-02-08'),
(8,5,'2024-02-09'),
(9,3,'2024-02-10'),
(9,7,'2024-02-11'),
(10,1,'2024-02-12'),
(10,2,'2024-02-13'),
(10,5,'2024-02-14'),
(11,4,'2024-02-15'),
(11,6,'2024-02-16'),
(12,1,'2024-02-18'),
(12,3,'2024-02-19'),
(13,2,'2024-02-20'),
(13,8,'2024-02-21'),
(14,5,'2024-02-22'),
(14,7,'2024-02-23'),
(15,1,'2024-03-01'),
(15,4,'2024-03-02'),
(16,3,'2024-03-05'),
(16,5,'2024-03-06'),
(17,2,'2024-03-08'),
(18,6,'2024-03-10'),
(19,8,'2024-03-12');

D. Examinations – 10 records
INSERT INTO exams
(course_id, exam_name, exam_date, max_marks)
VALUES
(1, 'DBMS Internal 1', '2024-02-20', 100),
(1, 'DBMS Final Exam', '2024-03-20', 100),
(2, 'Python Internal 1', '2024-02-21', 100),
(2, 'Python Final Exam', '2024-03-22', 100),
(3, 'Statistics Internal', '2024-02-22', 100),
(3, 'Statistics Final', '2024-03-25', 100),
(4, 'ML Internal Exam', '2024-02-25', 100),
(5, 'Analytics Internal', '2024-03-10', 100),
(6, 'Web Development Exam', '2024-04-10', 100),
(7, 'AI Internal Exam', '2024-04-15', 100);

E. Results – 30 records
INSERT INTO results
(exam_id, student_id, marks, grade)
VALUES
-- DBMS Internal 1
(1,1,85,'A'),
(1,2,92,'A'),
(1,4,76,'B'),
(1,6,88,'A'),
(1,8,65,'C'),
(1,10,95,'A'),
(1,12,72,'B'),
(1,15,55,'C'),

-- DBMS Final Exam
(2,1,90,'A'),
(2,2,96,'A'),
(2,4,82,'A'),
(2,6,91,'A'),
(2,8,70,'B'),
(2,10,98,'A'),
(2,12,78,'B'),
(2,15,62,'C'),

-- Python Internal
(3,1,78,'B'),
(3,3,88,'A'),
(3,5,65,'C'),
(3,7,92,'A'),
(3,10,84,'A'),
(3,13,73,'B'),
(3,17,95,'A'),

-- Python Final
(4,1,85,'A'),
(4,3,90,'A'),
(4,5,70,'B'),
(4,7,89,'A'),
(4,10,91,'A'),
(4,13,80,'A'),
(4,17,97,'A'),

-- Statistics Internal
(5,2,80,'A'),
(5,3,75,'B'),
(5,6,90,'A'),
(5,9,68,'C'),
(5,12,85,'A'),
(5,16,93,'A');
