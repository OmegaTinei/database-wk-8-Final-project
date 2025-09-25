--
-- Student Records System Database
--
-- This script creates a relational database for managing student, course, and teacher
-- information. It includes multiple tables with proper constraints and relationships
-- to demonstrate key database design principles like normalization and data integrity.
--

-- Create the database
CREATE DATABASE IF NOT EXISTS Student_Records;
USE Student_Records;

-- -----------------------------------------------------------------------------
-- 1. Create the Students table
-- This table stores core information about each student.
-- It serves as the main entity in our schema.
-- -----------------------------------------------------------------------------
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT, -- A unique identifier for each student (Primary Key)
    first_name VARCHAR(50) NOT NULL,          -- Student's first name (cannot be null)
    last_name VARCHAR(50) NOT NULL,           -- Student's last name (cannot be null)
    date_of_birth DATE,                       -- Student's date of birth
    email VARCHAR(100) UNIQUE NOT NULL        -- Student's email, must be unique and not null
);

-- -----------------------------------------------------------------------------
-- 2. Create the Teachers table
-- This table holds information about the teachers.
-- -----------------------------------------------------------------------------
CREATE TABLE Teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- -----------------------------------------------------------------------------
-- 3. Create the Courses table
-- This table stores details about the courses offered.
-- It includes a foreign key to link a course to its teacher,
-- demonstrating a one-to-many relationship.
-- -----------------------------------------------------------------------------
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(10) UNIQUE NOT NULL, -- A unique code for each course
    credits INT NOT NULL CHECK (credits >= 1), -- Ensure credits are a positive value
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id) ON DELETE SET NULL -- If a teacher is deleted, this field is set to NULL
);

-- -----------------------------------------------------------------------------
-- 4. Create the Enrollments table
-- This is a junction table to handle the Many-to-Many relationship between
-- Students and Courses.
-- A student can enroll in many courses, and a course can have many students.
-- -----------------------------------------------------------------------------
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,                  -- Foreign Key to the Students table
    course_id INT NOT NULL,                   -- Foreign Key to the Courses table
    enrollment_date DATE NOT NULL,
    grade VARCHAR(2),                         -- Stores the final grade (e.g., 'A', 'B', 'C')
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE, -- Deleting a student deletes their enrollments
    FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE,     -- Deleting a course deletes its enrollments
    UNIQUE (student_id, course_id)            -- Ensures a student can't enroll in the same course twice
);

-- -----------------------------------------------------------------------------
-- 5. Create the Student_Contacts table
-- This table demonstrates a One-to-One relationship with the Students table.
-- It's used for optional, supplementary contact information.
-- -----------------------------------------------------------------------------
CREATE TABLE Student_Contacts (
    student_id INT PRIMARY KEY,               -- This acts as both a Primary Key and a Foreign Key
    phone_number VARCHAR(15),
    address VARCHAR(255),
    emergency_contact_name VARCHAR(100),
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE -- Deleting a student deletes their contact info
);

-- -----------------------------------------------------------------------------
-- 6. Insert sample data to populate the tables for testing
-- -----------------------------------------------------------------------------
INSERT INTO Teachers (first_name, last_name, email) VALUES
('Omega', 'Usayi', 'omega.usayi@university.edu'),
('Tinashe', 'Pisira', 'tinashe.pisira@university.edu');

INSERT INTO Students (first_name, last_name, date_of_birth, email) VALUES
('Emily', 'usayi', '2000-05-15', 'emily.u@email.com'),
('Michael', 'Patsika', '2001-08-22', 'michael.p@email.com'),
('Graham', 'Mafunhiya', '2000-11-03', 'graham.m@email.com');

INSERT INTO Courses (course_name, course_code, credits, teacher_id) VALUES
('Database Systems', 'CS101', 4, 1),
('Introduction to Programming', 'CS102', 3, 2),
('Data Structures', 'CS201', 4, 1);

INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2023-09-01'),
(1, 2, '2023-09-01'),
(2, 1, '2023-09-02'),
(3, 3, '2023-09-03');

INSERT INTO Student_Contacts (student_id, phone_number, address) VALUES
(1, '555-1234', '123 University Ave');

-- -----------------------------------------------------------------------------
-
--7. The following queries demonstrate how to retrieve and join data from the tables.
-- -----------------------------------------------------------------------------
-- Get all students and the courses they are enrolled in
SELECT
    s.first_name,
    s.last_name,
    c.course_name,
    c.course_code
FROM
    Students s
JOIN
    Enrollments e ON s.student_id = e.student_id
JOIN
    Courses c ON e.course_id = c.course_id;

-- Get all courses and the name of their teacher
SELECT
    c.course_name,
    t.first_name AS teacher_first_name,
    t.last_name AS teacher_last_name
FROM
    Courses c
JOIN
    Teachers t ON c.teacher_id = t.teacher_id;
