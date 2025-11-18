--1)
SELECT * FROM Student;


--2)
SELECT professor_id, professor_name, areas_of_expertise, office_hours, email FROM Professor;


--3)
SELECT* FROM StudentProject_Info;



--4)
SELECT *
FROM Student
JOIN Project ON Student.student_id = Project.student_id;



--5)
SELECT * FROM Course ORDER BY course_name;



--6)
SELECT Student.student_id, Student.student_name, Project.topic, Course.course_name, Professor.professor_name
FROM Student
JOIN Project ON Student.student_id = Project.student_id
JOIN Course ON Project.course_id = Course.course_id
JOIN Professor ON Course.professor_id = Professor.professor_id
LIMIT 10;



--7)
SELECT DISTINCT Student.student_id, Student.student_name, Project.topic
FROM Student
JOIN Project ON Student.student_id = Project.student_id
JOIN Course ON Project.course_id = Course.course_id;



--8)
SELECT * FROM Student WHERE program_code IN ('BUAN', 'MIS');



--9)
SELECT LENGTH(student_name) AS name_length FROM Student;



--10)
-- Before DELETE 
SELECT * FROM Student WHERE student_id = 100; 
-- DELETE statement 
--to delete student record with student_id = 100, student_id = 100 is used as a foriegn key in project table. 
--so first we will delete that entry in the project table then we will delete the entry from the student table 
SELECT * FROM Project WHERE student_id = 100; 
DELETE FROM Project WHERE student_id = 100; 
DELETE FROM Student WHERE student_id = 100; 
-- After DELETE 
SELECT * FROM Student WHERE student_id = 100; 
-- ROLLBACK to undo the DELETE 
ROLLBACK; 
SELECT * FROM Student WHERE student_id = 100;


--11)
-- Before UPDATE 
SELECT * FROM Professor WHERE professor_id = 2020;
-- UPDATE statement 
UPDATE Professor SET office_hours = 'Monday(2.00-4.00)' WHERE professor_id = 2020; 
-- After UPDATE 
SELECT * FROM Professor WHERE professor_id = 2020; 
-- ROLLBACK to undo the UPDATE 
ROLLBACK; 
-- After ROLLBACK 
SELECT * FROM Professor WHERE professor_id = 2020; 


--12)
-- Before UPDATE 
SELECT * FROM Course WHERE course_id = 6383; 
-- Before UPDATE 
SELECT * FROM Course WHERE course_id = 6383; 
-- UPDATE statement 
UPDATE Course SET course_duration = '5 weeks' WHERE course_id = 6383; 
-- After UPDATE 
SELECT * FROM Course WHERE course_id = 6383; 
-- ROLLBACK to undo the UPDATE 
ROLLBACK; 
SELECT * FROM Course WHERE course_id = 6383; 

--13) SELECT program_code, AVG(age) ASaverage_ageFROM StudentGROUP BY program_code;--14)SELECT Project.topic, COUNT(Student.student_id) AS num_students FROM ProjectLEFT JOIN Student ON Project.student_id = Student.student_id GROUP BY Project.topic;cws


