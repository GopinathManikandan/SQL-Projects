drop database placement_analysis;
CREATE DATABASE placement_analysis;
USE placement_analysis;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    cgpa DECIMAL(3,2),
    tenth_mark DECIMAL(5,2),
    twelfth_mark DECIMAL(5,2),
    email VARCHAR(100)
);

CREATE TABLE Assessment_Type (
    assessment_id INT PRIMARY KEY,
    assessment_name VARCHAR(50),
    total_marks INT
);

CREATE TABLE Student_Performance (
    performance_id INT PRIMARY KEY,
    student_id INT,
    weekly1 INT,
    weekly2 INT,
    weekly3 INT,
    weekly4 INT,
    weekly5 INT,
    mock1 INT,
    mock2 INT,
    aptitude INT,
    programming INT,
    communication INT,
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

CREATE TABLE Domain (
    domain_id INT PRIMARY KEY,
    domain_name VARCHAR(50)
);

CREATE TABLE Placement_Result (
    result_id INT PRIMARY KEY,
    student_id INT,
    final_score DECIMAL(5,2),
    domain_id INT,
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (domain_id) REFERENCES Domain(domain_id)
);

CREATE TABLE Company (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(100),
    domain_id INT,
    job_role VARCHAR(100),
    package_lpa DECIMAL(4,2),
    FOREIGN KEY (domain_id) REFERENCES Domain(domain_id)
);

CREATE TABLE Staff (
    staff_id INT PRIMARY KEY,
    staff_name VARCHAR(100),
    skill_handled VARCHAR(50)
);