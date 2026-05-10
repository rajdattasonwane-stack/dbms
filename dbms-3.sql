drop database if exists studentdatabase;
create database studentdatabase;
use studentdatabase;

CREATE TABLE student (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    Email VARCHAR(100),
    Address VARCHAR(100)
);

-- Instructor Table
CREATE TABLE instructor (
    InstructorID INT PRIMARY KEY,
    Name VARCHAR(100),
    Department VARCHAR(100)
);

-- Course Table
CREATE TABLE course (
    CourseID INT PRIMARY KEY,
    Name VARCHAR(100),
    Credits INT,
    InstructorID INT,
    FOREIGN KEY (InstructorID)
    REFERENCES instructor(InstructorID)
);

-- Enrollment Table
CREATE TABLE enrollment (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID)
    REFERENCES student(StudentID),
    FOREIGN KEY (CourseID)
    REFERENCES course(CourseID)
);

-- Insert Students
INSERT INTO student VALUES
(1001, 'Amit', 21, 'amit@gmail.com', 'Pune'),
(1002, 'Sneha', 22, 'sneha@gmail.com', 'Mumbai'),
(1003, 'Ajay', 20, 'ajay@gmail.com', 'Pune'),
(1004, 'Priya', 23, 'priya@gmail.com', 'Delhi');

-- Insert Instructors
INSERT INTO instructor VALUES
(1, 'Dr. Sharma', 'Computer Science'),
(2, 'Dr. Patil', 'Electronics');

-- Insert Courses
INSERT INTO course VALUES
(101, 'Database Management', 4, 1),
(102, 'Operating System', 3, 1),
(103, 'Digital Electronics', 5, 2);

-- Insert Enrollments
INSERT INTO enrollment VALUES
(1, 1001, 101, '2024-01-15'),
(2, 1001, 102, '2024-01-18'),
(3, 1002, 101, '2024-01-20'),
(4, 1003, 103, '2024-02-01');
SELECT Name,Email
FROM student;

SELECT*FROM student
WHERE Age > 20;

SELECT * FROM student
WHERE StudentID=1003;

SELECT*FROM course
WHERE Credits > 3;

SELECT course.Name
FROM course
JOIN instructor
ON course.InstructorID = instructor.InstructorID
WHERE course.InstructorID=001;

SELECT*FROM student
ORDER BY Name ASC;

SELECT*FROM course
ORDER BY Credits DESC;

SELECT*FROM student
WHERE Address = 'Pune';

SELECT * FROM instructor
WHERE Department="Computer Science";

SELECT count(*) AS Total_Students
FROM student;

SELECT AVG(Age) AS Average_Age
FROM student;

UPDATE student
SET Address="Mumbai"
WHERE StudentID=1002;

SELECT*FROM student
WHERE Age between 20 and 22;

SELECT * FROM course
WHERE Credits=3 or 4;

SELECT * FROM student
WHERE Address <> "Mumbai";

SELECT*FROM student
WHERE Name LIKE 'A%';

SELECT student.* FROM student
JOIN enrollment ON student.StudentID=enrollment.StudentID
WHERE Enrollmentdata > '2024-01-10';

SELECT student.* FROM student
JOIN enrollment on student.StudentID=enrollment.StudentID
JOIN course on enrollment.CourseID=course.CourseID
WHERE course.Name="Database Management";

SELECT student.StudentID, student.Name, COUNT(enrollment.CourseId) AS course_count
FROM student 
JOIN enrollment ON student.StudentID = enrollment.StudentID
GROUP BY student.StudentID, student.Name
HAVING COUNT(enrollment.CourseId) > 1;

SELECT * FROM course
WHERE Credits=(SELECT MAX(Credits) FROM course);

SELECT * FROM STUDENT
WHERE Age > (SELECT AVG(Age) FROM student);

SELECT instructor.* , COUNT(course.CourseID) AS course_count
from instructor
join course on instructor.InstructorID=course.InstructorID
GROUP BY instructor.InstructorID
having COUNT(course.CourseID) > 1;

SELECT *FROM Student
WHERE StudentID IN (SELECT StudentID FROM Enrollment E
    JOIN Course C ON E.CourseID = C.CourseID
    GROUP BY StudentID
    HAVING SUM(C.Credits) = (SELECT MAX(TotalCredits) FROM (
            SELECT SUM(C2.Credits) AS TotalCredits
            FROM Enrollment E2
            JOIN Course C2 ON E2.CourseID = C2.CourseID
            GROUP BY E2.StudentID) AS StudentTotals));

SELECT *
FROM Course
WHERE CourseID NOT IN (
    SELECT DISTINCT CourseID
    FROM Enrollment
);      
