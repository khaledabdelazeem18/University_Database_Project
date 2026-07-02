
--Implementation Phase


CREATE DATABASE university;


CREATE TABLE Department (
    DeptCode INT PRIMARY KEY,
    DeptName VARCHAR(100) UNIQUE NOT NULL,
    OfficeNumber VARCHAR(20),
    OfficePhone VARCHAR(20),
    College VARCHAR(40) 
);


CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    SSN VARCHAR(20) UNIQUE NOT NULL,
    StudentName VARCHAR(100) NOT NULL,
    CurrentAddress NVARCHAR(200),
    CurrentPhone VARCHAR(20),
    PermanentAddress NVARCHAR(200),
    PermanentPhone VARCHAR(20),
    BirthDate DATE,
    Sex CHAR(1),
    StudyYear INT,
    Section VARCHAR(20),
    DeptCode INT NOT NULL,
    FOREIGN KEY (DeptCode) REFERENCES Department(DeptCode)
);


CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY,
    InstructorName VARCHAR(100) NOT NULL,
    Salary DECIMAL(10,2),
    DeptCode INT NOT NULL,
    FOREIGN KEY (DeptCode) REFERENCES Department(DeptCode)
);
CREATE TABLE Course (
    CourseNo INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    Description VARCHAR(255),
    Semester VARCHAR(20),
    DeptCode INT NOT NULL,
    FOREIGN KEY (DeptCode) REFERENCES Department(DeptCode)
);
CREATE TABLE Section (
    SectionID INT PRIMARY KEY,
    SectionNo INT NOT NULL,
    Year INT NOT NULL,
    CourseNo INT NOT NULL,
    InstructorID INT NOT NULL,
    FOREIGN KEY (CourseNo) REFERENCES Course(CourseNo),
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);


CREATE TABLE Register (
    StudentID INT,
    CourseNo INT,
    PRIMARY KEY (StudentID , CourseNo),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseNo) REFERENCES Course(CourseNo)
);


INSERT INTO Department VALUES
(1, 'Computer Science', 'A101', '01001', 'Engineering'),
(2, 'Information Systems','B202', '01002', 'Computing'),
(3, 'Business Administration','C303', '01003', 'Commerce');


INSERT INTO Student VALUES
(1, '30010001', 'Ali Ahmed', 'Cairo', '0111111111', 'Giza', '0111111112', '2003-05-10', 'M', 3, 'A', 1),
(2, '30010002', 'Mona Hassan', 'Alexandria', '0111111113', 'Alexandria', '0111111114', '2002-07-15', 'F', 4, 'B', 1),
(3, '30010003', 'Omar Salah', 'Mansoura', '0111111115', 'Mansoura', '0111111116', '2004-02-20', 'M', 2, 'A', 2),
(4, '30010004', 'Sara Adel', 'Tanta', '0111111117', 'Tanta', '0111111118', '2003-11-01', 'F', 3, 'C', 3),
(5, '30010005', 'Youssef Nabil', 'Cairo', '0111111119', 'Cairo', '0111111120', '2002-09-09', 'M', 4, 'B', 2);


INSERT INTO Instructor VALUES
(1, 'Dr. Ahmed Ali', 8000.00, 1),
(2, 'Dr. Sara Mohamed', 9500.00, 1),
(3, 'Dr. Omar Hassan', 7000.00, 2),
(4, 'Dr. Mona Adel', 8500.00, 3),
(5, 'Dr. Khaled Samy', 7800.00, 2);


INSERT INTO Course VALUES
(101, 'Database', 'Database Systems Concepts', 'Fall', 1),
(102, 'Programming', 'Programming Fundamentals', 'Fall', 1),
(201, 'Networks', 'Computer Networks Basics', 'Spring', 2),
(202, 'System Analysis', 'Systems Analysis and Design', 'Spring', 2),
(301, 'Marketing', 'Introduction to Marketing', 'Fall', 3);


INSERT INTO Section VALUES
(1, 1, 2025, 101, 1),
(2, 2, 2025, 101, 2),
(3, 1, 2025, 102, 2),
(4, 1, 2025, 201, 3),
(5, 1, 2025, 202, 5),
(6, 1, 2025, 301, 4);


INSERT INTO Register VALUES
(1, 101),
(1, 102),
(1, 201),
(2, 101),
(2, 201),
(3, 201),
(3, 202),
(4, 301),
(5, 201),
(5, 202);



--Index

CREATE INDEX idx_student_dept
ON Student(DeptCode);

CREATE INDEX idx_instructor_dept
ON Instructor(DeptCode);

CREATE INDEX idx_course_dept
ON Course(DeptCode);

CREATE INDEX idx_section_course
ON Section(CourseNo);

CREATE INDEX idx_section_instructor
ON Section(InstructorID);

CREATE INDEX idx_register_student
ON Register(StudentID);

CREATE INDEX idx_register_course
ON Register(CourseNo);

CREATE INDEX idx_instructor_salary
ON Instructor(Salary);

select * from Instructor
select * from Department
select * from Section
select * from Course
select * from Student
select * from Register

--Query Phase


--1
select count(InstructorId) as no_of_instructor , DeptName
from Instructor i
join Department d
on i.DeptCode = d.DeptCode
group by DeptName


--2
select Top 1 DeptName 
from Department d
join Course c
on d.DeptCode = c.DeptCode
group by DeptName
order by count(CourseNo) desc

--3
select InstructorName ,CourseName 
from Instructor i 
join Section s
on i.InstructorID = s.InstructorID
join Course c
on s.CourseNo = c.CourseNo

--4 
select count(StudentId) as no_of_student , DeptName
from Student s
join Department d
on s.DeptCode = d.DeptCode
group by (DeptName)

--5 
select Top 1 DeptName 
from Department d
join Instructor i
on d.DeptCode = i.DeptCode
group by DeptName
order by sum(salary) desc

--6 
select TOP 1 DeptName 
from Department d
join Student s
on d.DeptCode = s.DeptCode
group by DeptName
order by count(StudentID) desc

--7
select InstructorName 
from Instructor i
join Department d
on i.DeptCode = d.DeptCode
where Salary > (select avg(salary) from Instructor )

--8
select OfficePhone 
from Department d
join Instructor i
on d.DeptCode = i.DeptCode
where Salary = (select max(Salary) from Instructor)
--9
select StudentName 
from Student s
join Course c
on s.DeptCode = c.DeptCode
group by StudentName
having count(CourseNo) > 3

--10
select count(InstructorId) as No_Of_Instructor , CourseName 
from Instructor i
join Course c
on i.DeptCode = c.DeptCode
group by CourseName
order by count(InstructorID)


--Procedure
go 
Create procedure UniversityProcedure
AS Begin


--1
select count(InstructorId) as no_of_instructor , DeptName
from Instructor i
join Department d
on i.DeptCode = d.DeptCode
group by DeptName


--2
select Top 1 DeptName 
from Department d
join Course c
on d.DeptCode = c.DeptCode
group by DeptName
order by count(CourseNo) desc

--3
select InstructorName ,CourseName 
from Instructor i 
join Section s
on i.InstructorID = s.InstructorID
join Course c
on s.CourseNo = c.CourseNo

--4 
select count(StudentId) as no_of_student , DeptName
from Student s
join Department d
on s.DeptCode = d.DeptCode
group by (DeptName)

--5 
select Top 1 DeptName 
from Department d
join Instructor i
on d.DeptCode = i.DeptCode
group by DeptName
order by sum(salary) desc

--6 
select TOP 1 DeptName 
from Department d
join Student s
on d.DeptCode = s.DeptCode
group by DeptName
order by count(StudentID) desc

--7
select InstructorName 
from Instructor i
join Department d
on i.DeptCode = d.DeptCode
where Salary > (select avg(salary) from Instructor )

--8
select OfficePhone 
from Department d
join Instructor i
on d.DeptCode = i.DeptCode
where Salary = (select max(Salary) from Instructor)

--9
select StudentName 
from Student s
join Course c
on s.DeptCode = c.DeptCode
group by StudentName
having count(CourseNo) > 3

--10
select count(InstructorId) as No_Of_Instructor , CourseName 
from Instructor i
join Course c
on i.DeptCode = c.DeptCode
group by CourseName
order by count(InstructorID)

end
go




 


