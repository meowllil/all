
DROP TABLE IF EXISTS ProjectMembers;
DROP TABLE IF EXISTS Members;
DROP TABLE IF EXISTS Projects;
DROP TABLE IF EXISTS EquipmentRentals;
DROP TABLE IF EXISTS Equipment;
DROP TABLE IF EXISTS Clients;
DROP TABLE IF EXISTS StudentGrades;

--1
CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255)
);

CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(255)
);

CREATE TABLE ProjectMembers (
    project_id INT,
    member_id INT,
    PRIMARY KEY (project_id, member_id),

    FOREIGN KEY (project_id)
        REFERENCES Projects(project_id),

    FOREIGN KEY (member_id)
        REFERENCES Members(member_id)
);
--в одной ячейке хранится несколько значений вместо одного, что противорочит 1НФ

--2
CREATE TABLE Clients (
    client_id INT PRIMARY KEY,
    client_name VARCHAR(255),
    client_email VARCHAR(255)
);

CREATE TABLE Equipment (
    equipment_id INT PRIMARY KEY,
    equipment_name VARCHAR(255)
);

CREATE TABLE EquipmentRentals (
    client_id INT,
    equipment_id INT,
    rental_date DATE,

    PRIMARY KEY (client_id, equipment_id),

    FOREIGN KEY (client_id)
        REFERENCES Clients(client_id),

    FOREIGN KEY (equipment_id)
        REFERENCES Equipment(equipment_id)
);
--Clients: имя и email зависят от полного первичного ключа client_id
--Equipment: название оборудования зависит от полного первичного ключа equipment_id
--EquipmentRentals: дата аренды зависит от всего составного ключа (client_id, equipment_id)

--3
--В исходной таблице assignments_and_grades содержит несколько заданий и оценок 
--1НФ
CREATE TABLE StudentGrades (
    student_id INT,
    course_id INT,
    student_name VARCHAR(255),
    course_professor VARCHAR(255),
    assignment_name VARCHAR(255),
    grade INT,

    PRIMARY KEY (student_id, course_id, assignment_name)
);

--2НФ
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(255)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_professor VARCHAR(255)
);

CREATE TABLE StudentGrades (
    student_id INT,
    course_id INT,
    assignment_name VARCHAR(255),
    grade INT,

    PRIMARY KEY (student_id, course_id, assignment_name),

    FOREIGN KEY (student_id)
        REFERENCES Students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES Courses(course_id)
);