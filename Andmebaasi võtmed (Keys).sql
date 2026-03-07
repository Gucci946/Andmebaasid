CREATE DATABASE Anton
USE Anton

CREATE TABLE Groups (
    group_id INT PRIMARY KEY,
    group_name VARCHAR(50) NOT NULL UNIQUE
);
SELECT * FROM Groups

INSERT INTO Groups (group_id, group_name)
VALUES (1, 'IKTpv25'), (5, 'Ford');

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    group_id INT,
    FOREIGN KEY (group_id) REFERENCES Groups(group_id)
);
SELECT * FROM Students

INSERT INTO Students (student_id, first_name, group_id)
VALUES (2, 'Lev', 1);

--Simple key--
CREATE TABLE Books (
    isbn VARCHAR(20) PRIMARY KEY,
    title VARCHAR(100)
);
SELECT * FROM Books

INSERT INTO Books (isbn, title)
VALUES ('Anton115', 'Leva11');

--Composite Key--
CREATE TABLE StudentCourses (
    stud_id INT,
    course_id INT,
    PRIMARY KEY (stud_id, course_id)
);
SELECT * FROM StudentCourses

INSERT INTO StudentCourses (stud_id, course_id)
VALUES (1, 3);

--Compound Key--
CREATE TABLE Orders (
    order_id INT,
    product_id INT,
    student_id INT,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);
SELECT * FROM Orders

INSERT INTO Orders (order_id, product_id, student_id)
VALUES (1, 10, 2);

--Superkey example--
CREATE TABLE Teachers (
    teacher_id INT PRIMARY KEY,
    email VARCHAR(100) UNIQUE,
    name VARCHAR(50)
);
SELECT * FROM Teachers

INSERT INTO Teachers (teacher_id, email, name)
VALUES (1, 'teacher1@mail.com', 'Anton');

--Candidate Key example--
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    personal_code VARCHAR(20) UNIQUE,
    name VARCHAR(50)
);
SELECT * FROM Employees

INSERT INTO Employees (employee_id, personal_code, name)
VALUES (1, 'EE12345', 'Mark');

--Alternate Key example--
SELECT * FROM Employees
