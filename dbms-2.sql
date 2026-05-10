USE studentdatabase; 
 
CREATE VIEW student_view AS 
SELECT * 
FROM studentinfo; 
 
SELECT * 
FROM student_view;  -- Output 1 
 
CREATE VIEW student_course_detail AS 
SELECT  
    studentinfo.Studentid, 
    studentinfo.Name AS Student_Name, 
    courseinfo.Name AS Course_Name, 
    courseinfo.Credits 
FROM studentinfo 
INNER JOIN enrollmentinfo  
    ON studentinfo.Studentid = enrollmentinfo.Studentid 
INNER JOIN courseinfo  
    ON enrollmentinfo.Courseid = courseinfo.Courseid; 
 
SELECT * 
FROM student_course_detail; -- Output 2 
 
SELECT Course_Name  
FROM student_course_detail  
WHERE Studentid = 105;  -- Output 3 
 
SELECT Student_Name  
FROM student_course_detail  
WHERE Course_Name = 'DBMS'; -- Output 4 
 
SELECT Student_Name  
FROM student_course_detail  
where Credits>=4;
 
CREATE VIEW personal_info AS 
SELECT  
    Studentid, 
    Name 
FROM studentinfo; 
 
SELECT * 
FROM personal_info;   -- Output 6 
 
CREATE VIEW student_age AS 
SELECT  
    Name 
FROM studentinfo 
WHERE Age > 18; 
 
SELECT * 
FROM student_age;   -- Output 7 
 
UPDATE personal_info 
SET Name = 'Tanshu' 
WHERE Studentid = 101; 
 
CREATE INDEX idx_studentid 
ON studentinfo (Studentid); 
 
SELECT * FROM studentinfo 
WHERE Studentid = 105;    -- Output 8 
 
CREATE INDEX idx_name_age 
ON studentinfo (Name, Age); 
 
SELECT * FROM studentinfo 
WHERE Name = 'Rahul' AND Age = 20;  -- Output 9 
 
CREATE UNIQUE INDEX idx_unique_email 
ON studentinfo (Email); 
 
CREATE INDEX idx_enroll_student 
ON enrollmentinfo (Studentid); 
 
CREATE INDEX idx_enroll_course 
ON enrollmentinfo (Courseid); 
 
SELECT * 
FROM studentinfo 
INNER JOIN enrollmentinfo 
ON studentinfo.Studentid = enrollmentinfo.Studentid;  -- Output 10 
 
DROP INDEX idx_studentid ON studentinfo;