-- Display all student records.  
SELECT * FROM students;  

-- Display all available courses. 
SELECT * FROM courses;

-- Find students aged above 21. 
SELECT * FROM students WHERE age>21;

-- Display students from Bangalore. 
SELECT * FROM students WHERE city='Bangalore';

-- Find courses having more than 3 credits. 
SELECT * FROM courses WHERE credits>3;

-- Display students admitted after February 2024. 
SELECT * FROM students WHERE admission_date>'2024-02-28';

-- Display courses with fees above ₹12,000. 
SELECT * FROM courses WHERE course_fee>12000;

-- Sort students alphabetically by name. 
SELECT * FROM students ORDER BY name;
