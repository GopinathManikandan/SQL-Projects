select * from Student;
select * from Assessment_Type;
select * from Student_Performance;
select * from Domain;
select * from Placement_Result;
select * from Company;
select * from Staff;


-- Show all students.
select * from Student;

-- Show only female students.
select * from Student where gender = "Female";

-- Count total number of students.
select count(*) from Student;

-- Count male and female students separately.
select gender , count(*) as Count_of_gender from student group by gender;

-- Find the average CGPA of all students.
select avg(cgpa) as Avg_cgpa from Student;

-- Show students with CGPA above 8.0.
select * from Student where cgpa >= 8.0;

-- Display students sorted by CGPA (highest first).
select student_name, cgpa from Student order by cgpa desc;

-- Find highest programming mark.
select max(programming) as max_programming from Student_Performance ;

-- Find lowest programming mark.
select min(programming) as max_programming from Student_Performance ;

-- List students who scored more than 85 in programming.
select programming, student_id from Student_Performance where programming >= 85;

-- LEVEL 2 – Intermediate Analysis

-- Find top 5 students based on programming mark.
select student_id, programming from Student_Performance order by programming desc limit 5;

-- Find students whose mock1 mark is greater than aptitude.
select s.student_id, s.Student_name , sp.aptitude
from Student s
join Student_Performance sp on sp.performance_id = s.Student_id
where sp.mock1 > sp.aptitude;

-- Calculate overall weekly average for each student.
select s.Student_name,
ROUND((sp.weekly1 + sp.weekly2 + sp.weekly3 + sp.weekly4 + sp.weekly5)/5,2) AS weekly_avg
from Student s
join Student_Performance sp on s.student_id = sp.student_id;

-- Find students eligible for Software domain.
select s.Student_name, sp.programming
from Student s
join Student_Performance sp ON s.student_id = sp.student_id
where sp.programming >= 75;

-- Find students not eligible for placement.
select s.Student_name, sp.programming
from Student s
join Student_Performance sp ON s.student_id = sp.student_id
where sp.programming <=60;

-- Count number of students in each domain.
select d.domain_name, COUNT(*) AS total_students
from Placement_Result pr
join Domain d ON pr.domain_id = d.domain_id
group by d.domain_name;

-- Find students whose CGPA is above overall average CGPA.
select s.student_name , s.cgpa
from Student s
WHERE cgpa > (SELECT AVG(cgpa) FROM Student);

-- Students with Programming > 80 AND Aptitude > 80
select s.student_name from Student s
join Student_performance sp on sp.student_id = s.Student_id
where sp.programming > 80 and aptitude > 80;

-- Company Count for Each Domain
select d.domain_name, COUNT(c.company_id) AS total_companies
from Company c
join Domain d  on c.domain_id = d.domain_id
group by d.domain_name;

-- Students with Communication < 60 BUT Programming > 80
select s.student_name, sp.programming, sp.communication
FROM Student s
JOIN Student_Performance sp
ON s.student_id = sp.student_id
WHERE sp.communication < 60
AND sp.programming > 80;