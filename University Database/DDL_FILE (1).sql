/*Create Tables */
/*Program Table */ 
CREATE TABLE Program (
    program_code        VARCHAR(30) NOT NULL,
    program_name        VARCHAR(30) NOT NULL,
    number_of_students  INTEGER,
	program_duration 	VARCHAR(30),
	tuition_fee			VARCHAR(30),
    CONSTRAINT PK_Program PRIMARY KEY (program_code)
	
);

/*Course Table*/
CREATE TABLE Course (
	course_id			INTEGER     NOT NULL,
    course_name         VARCHAR(30) NOT NULL,
	course_duration 	VARCHAR(30),
	number_of_credits   INTEGER,
	prerequisites       INTEGER,
	professor_id		INTEGER,
	program_code		VARCHAR(30),

    CONSTRAINT PK_Course PRIMARY KEY (course_id),
	CONSTRAINT FK_Course_program_code FOREIGN KEY (program_code) REFERENCES Program
	
);

/*Professor Table*/
CREATE TABLE Professor (
	professor_id		INTEGER     NOT NULL,
    professor_name      VARCHAR(30) NOT NULL,
	areas_of_expertise	VARCHAR(30),
	office_hours	    VARCHAR(30),
	email               VARCHAR(30),
	course_id			INTEGER,

    CONSTRAINT PK_Professor PRIMARY KEY (professor_id),
	CONSTRAINT FK_Professor_course_id FOREIGN KEY (course_id) REFERENCES Course
	
);


/*Student Table*/
CREATE TABLE Student (
	student_id		    INTEGER     NOT NULL,
    student_name        VARCHAR(30) NOT NULL,
	age					INTEGER,
	gender				VARCHAR(10),
	address				VARCHAR(100),
	program_code        VARCHAR(30),

    CONSTRAINT PK_Student PRIMARY KEY (student_id),
	CONSTRAINT FK_Student_program_code FOREIGN KEY (program_code) REFERENCES Program
	
);

/*Project Table*/
CREATE TABLE Project (
	project_id		    INTEGER     NOT NULL,
    topic               VARCHAR(30) NOT NULL,
	start_date			DATE,
	end_date		    DATE,
	grade			    VARCHAR(30),
	student_id          INTEGER,

    CONSTRAINT PK_Project PRIMARY KEY (project_id),
	CONSTRAINT FK_Student_project FOREIGN KEY (student_id) REFERENCES Student
	
);


/* Create Sequence*/
-- StudentID 
CREATE SEQUENCE SEQ_Student_id
    INCREMENT BY 100
    START WITH 600
    NO MAXVALUE
    MINVALUE 100;
	
--ProjectID
CREATE SEQUENCE SEQ_Project_id
    INCREMENT BY 10
    START WITH 60
    NO MAXVALUE
    MINVALUE 10;
	
--ProfessorID
CREATE SEQUENCE SEQ_Professor_id
    INCREMENT BY 1
    START WITH 2025
    NO MAXVALUE
    MINVALUE 2020;
 
 


/* Create Trigger*/
--Project trigger
--Business purpose: this trigger automatically assignes project defaults when the record is inserted. 
CREATE OR REPLACE FUNCTION assign_project_defaults()
RETURNS TRIGGER AS $$
BEGIN
    -- Check if any of project_id, start_date, or end_date is null
    IF NEW.project_id IS NULL OR NEW.start_date IS NULL OR NEW.end_date IS NULL THEN
        -- Automatically assign a project_id (assuming an auto-incrementing sequence)
        NEW.project_id := COALESCE(NEW.project_id, nextval('SEQ_Project_id'));
        -- Assign start_date as the current system date if it is null
        NEW.start_date := COALESCE(NEW.start_date, CURRENT_DATE);
        -- Assign end_date as one month ahead of the start date if it is null
        NEW.end_date := COALESCE(NEW.end_date, NEW.start_date + INTERVAL '1 month');
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
CREATE TRIGGER before_insert_project
BEFORE INSERT ON Project
FOR EACH ROW
EXECUTE FUNCTION assign_project_defaults();


--- Student Trigger
-- Business purpose: The Student trigger automatically assigns a sequential student ID to a newly-inserted row in the student table. 
CREATE OR REPLACE FUNCTION assign_student_id()
RETURNS TRIGGER AS $$
BEGIN
  IF NEW.student_id IS NULL THEN
    NEW.student_id := nextval('SEQ_Student_id');
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;
CREATE TRIGGER Student_id_trigger
BEFORE INSERT ON Student
FOR EACH ROW
EXECUTE FUNCTION assign_Student_id();


--Professor Trigger 
--Business purpose: The Professor trigger automatically assigns a sequential professor ID to a newly-inserted row in the professor table. 
CREATE OR REPLACE FUNCTION professor_insert_trigger()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.professor_id IS NULL THEN
    NEW.professor_id := nextval('SEQ_Professor_id');
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;
CREATE TRIGGER set_professor_defaults
BEFORE INSERT ON Professor
FOR EACH ROW
EXECUTE FUNCTION professor_insert_trigger();



/* Create Views */
-- STUDENT
--Business purpose: The Student view will be used primarily for rapidly fetching student information. 
CREATE OR REPLACE VIEW StudentInfo AS
SELECT student_id, student_name, age, gender, address, program_code
FROM Student;

-- Project
--Business purpose: The Project view will be used to populate a list of projects for students to pursue 
CREATE OR REPLACE VIEW ProjectInfo AS
SELECT project_id, topic, start_date, end_date, grade, student_id
FROM Project;
 
--- StudentProject_Info
--Business purpose: Upon runnning this view it will populate the stdent names, student_id, project they are assgned and project_id 
CREATE OR REPLACE VIEW StudentProject_Info AS
Select s.student_id, s.student_name, p.topic, p.project_id 
FROM Student S
Left join Project p   ON s.student_id = p.student_id  ;

--Course
--Business purpose: The Course view shows the summary of all the courses
CREATE OR REPLACE VIEW CourseInfo AS
SELECT course_name, course_duration, professor_name
FROM Course c Join Professor p 
ON c.professor_id=p.professor_id





/* Create indices for natural keys, foreign keys, and frequently-queried columns */
-- Student
-- Index on Student_id
CREATE INDEX IDX_Student_id ON Student (student_id);
 
-- Professor
-- Index on professor_id
CREATE INDEX IDX_Professor_id ON Professor (professor_id);
 
-- Course
-- Index on course_id
CREATE INDEX IDX_Course_id ON Course (course_id);
 
-- Project
-- Index on project_id
CREATE INDEX IDX_Project_id ON Project (project_id);



/* DROP statements to clean up objects from previous run */
--Indices
DROP INDEX IDX_Student_id;
DROP INDEX IDX_Professor_id;
DROP INDEX IDX_Course_id;
DROP INDEX IDX_Project_id;

--View
DROP VIEW StudentInfo;
DROP VIEW ProjectInfo;
DROP VIEW StudentProject_Info;
DROP VIEW CourseInfo;

--Trigger
DROP TRIGGER IF EXISTS Student_id_trigger ON Student;
DROP TRIGGER IF EXISTS before_insert_project ON Project;
DROP TRIGGER IF EXISTS professor_insert_trigger ON Professor;

--Sequence
DROP SEQUENCE IF EXISTS SEQ_Student_id;
DROP SEQUENCE IF EXISTS SEQ_Project_id;
DROP SEQUENCE IF EXISTS SEQ_PROFESSOR_ID;


-- Tables
DROP TABLE Professor;
DROP TABLE Course;
DROP TABLE Project;
DROP TABLE Student;
DROP TABLE Program;
