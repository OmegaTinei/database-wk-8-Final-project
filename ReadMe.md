Student Records System Database
This repository contains a comprehensive SQL script for a Student Records Management System. The database is designed to manage student, teacher, course, and enrollment information. It serves as a practical example of relational database design, demonstrating key concepts such as normalization, primary and foreign keys, and various relationships.

Table of Contents
Overview

Database Schema

Getting Started

Key Features & Concepts

Example Queries

Overview
The student_records.sql script creates a Student_Records database with five interconnected tables:

Students: Stores personal information for each student.

Teachers: Stores information for all teachers.

Courses: Contains details about each course, including its assigned teacher.

Enrollments: A junction table that links Students and Courses to handle the many-to-many relationship.

Student_Contacts: A table that demonstrates a one-to-one relationship with Students for storing optional contact information.

Database Schema
The schema is structured to ensure data integrity and minimize redundancy, following the principles of database normalization.

Students Table:

student_id (PRIMARY KEY, AUTO_INCREMENT)

first_name, last_name (NOT NULL)

email (UNIQUE, NOT NULL)

Teachers Table:

teacher_id (PRIMARY KEY, AUTO_INCREMENT)

first_name, last_name (NOT NULL)

email (UNIQUE, NOT NULL)

Courses Table:

course_id (PRIMARY KEY, AUTO_INCREMENT)

course_code (UNIQUE, NOT NULL)

teacher_id (FOREIGN KEY to Teachers.teacher_id)

Enrollments Table:

enrollment_id (PRIMARY KEY, AUTO_INCREMENT)

student_id (FOREIGN KEY to Students.student_id)

course_id (FOREIGN KEY to Courses.course_id)

UNIQUE(student_id, course_id) composite key to prevent duplicate enrollments.

Student_Contacts Table:

student_id (PRIMARY KEY, FOREIGN KEY to Students.student_id)

Getting Started
To use this database, simply execute the student_records.sql script in your MySQL environment. You can use a command-line client or a graphical tool like MySQL Workbench or phpMyAdmin.

mysql -u your_username -p < student_records.sql

The script will automatically create the database, all the tables, and populate them with sample data.

Key Features & Concepts
Primary and Foreign Keys: Establishes clear relationships between tables.

AUTO_INCREMENT: Automatically generates unique IDs for new records.

NOT NULL and UNIQUE: Enforces data integrity by preventing missing or duplicate values where they are not allowed (e.g., email addresses).

ON DELETE SET NULL and ON DELETE CASCADE: Defines the behavior of foreign keys when a record in the parent table is deleted. CASCADE will automatically delete dependent records (e.g., deleting a student also deletes their enrollments), while SET NULL will set the foreign key to NULL (e.g., if a teacher is deleted, their teacher_id on courses is set to NULL).

Example Queries
The script includes a few example queries to help you get started:

Retrieve Student Enrollments:

SELECT
    s.first_name,
    s.last_name,
    c.course_name
FROM
    Students s
JOIN
    Enrollments e ON s.student_id = e.student_id
JOIN
    Courses c ON e.course_id = c.course_id;

Find a Course's Teacher:

SELECT
    c.course_name,
    t.first_name AS teacher_first_name,
    t.last_name AS teacher_last_name
FROM
    Courses c
JOIN
    Teachers t ON c.teacher_id = t.teacher_id;
