/*Inserting values */
--Program
INSERT INTO Program (program_code, program_name, number_of_students, program_duration, tuition_fee) VALUES
('OPRE', 'Operations', 575 , '2 years', 60000),
('BUAN', 'Business Analytics', 600 , 'twoyears', 57000),
('MIS', 'Information Technology', 612 , 'twoyears', 62000),
('REAL', 'Real Estate', 300, 'twoyears', 40000),
('CS', 'Computer Science', 500, 'twoyears', 30000);


--Course
INSERT INTO course (course_id, course_name, course_duration, number_of_credits, prerequisites, professor_id,program_code) VALUES
(6383, 'BA with R', '8 weeks', 3 ,6940 ,2020,'BUAN'),
(6470, 'Applied ML', '8 weeks', 3 ,6940 , 2022,'OPRE'),
(6350, 'Marketing Management', '6 weeks', 3 ,6870 ,2024,'REAL'),
(6870, 'Professional Development ', '8 weeks', 1 ,6383 ,2023,'CS' ),
(6940, 'Advanced statistics', '8 weeks', 3 ,6870 , 2021,'MIS');


--Student
INSERT INTO Student (student_id, student_name, age, gender, address, program_code) VALUES
('100', 'Smith', 22 , 'Male', '101-09 120th St, 11419', 'BUAN'),
('200','Brown',22,'Male','202-10 125th St, 11500', 'OPRE'),
('300', 'Williams', 23 , 'Male', '301-10 125th St, 11425', 'MIS'),
('400', 'Davis', 22 , 'Male', '401-09 130th St, 11500', 'REAL'),
('500', 'Clark', 21 , 'Female', '501-09 130th St, 11619', 'CS') ;


--Project
INSERT INTO Project (project_id, topic, start_date, end_date, grade, student_id) VALUES
(10, 'Student Grade Tracker', '2023-01-01', '2023-02-01', 'A', 100),
(20, 'Event Registration System', '2023-02-01', '2023-03-01', 'B', 200),
(30, 'Library Management System', '2023-03-01', '2023-04-01', 'C', 300),
(40, 'Online Quiz System', '2023-04-01', '2023-05-01', 'A', 400),
(50, 'Course Registration System', '2023-05-01', '2023-06-01', 'B', 500);


--Professor
INSERT INTO Professor (professor_id, professor_name, areas_of_expertise,office_hours, email, course_id) VALUES
( 2020, 'Victor', 'Business Analytics', 'Monday(3.00-5.00)', 'victor2020@gmail.com',' 6383'),
( 2021, 'Frank', 'Data Visualization', 'Friday(1.45-3.00)', 'frank2021@gmail.com','6940'),
( 2022, 'George', 'System Project Management', 'Wednesday(10.00-12.00)', 'george2022@gmail.com', '6470'),
( 2023, 'Mike', 'Database Foundations', 'Tuesday(1.00-3.00)', 'mike2023@gmail.com', '6350'),
( 2024, 'Parker', 'Advanced Statistics', 'Thursday(11.30-1.30)', 'parker2024@gmail.com', '6870');
