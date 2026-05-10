CREATE DATABASE studentdatabase; 
SHOW DATABASES; 
USE studentdatabase; 
 
CREATE TABLE studentinfo( 
 Studentid INT PRIMARY KEY, 
 Name VARCHAR(25), 
 Email VARCHAR(25), 
 Age INT, 
 Address VARCHAR(50) 
); 
 
CREATE TABLE instructorinfo( 
 Instructorid INT PRIMARY KEY, 
 Name VARCHAR(25), 
 Email VARCHAR(25), 
 Department VARCHAR(50) 
); 
 
CREATE TABLE courseinfo( 
 Courseid INT PRIMARY KEY, 
 Name VARCHAR(25), 
 Credits INT, 
 Instructorid INT, 
 FOREIGN KEY(Instructorid) 
 REFERENCES instructorinfo(Instructorid) 
); 
 
CREATE TABLE enrollmentinfo ( 
 Enrollmentid INT PRIMARY KEY, 
 Instructorid INT, 
 Studentid INT, 
 Courseid INT, 
 EnrollmentDate DATE, 
 FOREIGN KEY(Instructorid) 
  REFERENCES instructorinfo(Instructorid), 
 FOREIGN KEY (Studentid) 
  REFERENCES studentinfo(Studentid), 
 FOREIGN KEY (Courseid) 
  REFERENCES courseinfo(Courseid) 
); 
 
 
 
 
INSERT INTO studentinfo(Studentid,Name,Email,Age,Address) 
VALUES 
 (101,'Amit','amit@gmail.com',18,'Pune'), 
 (102,'Neha','neha@gmail.com',19,'Mumbai'), 
 (103,'Rahul','rahul@gmail.com',20,'Nashik'), 
 (104,'Sneha','sneha@gmail.com',18,'Nagpur'), 
 (105,'Rohit','rohit@gmail.com',21,'Kolhapur'), 
 (106,'Pooja','pooja@gmail.com',19,'Satara'), 
 (107,'Kunal','kunal@gmail.com',20,'Solapur'), 
 (108,'Anjali','anjali@gmail.com',18,'Aurangabad'), 
 (109,'Sagar','sagar@gmail.com',21,'Ahmednagar'), 
 (110,'Priya','priya@gmail.com',19,'Thane'), 
 (111,'Om','om@gmail.com',18,'Jalgaon'), 
 (112,'Isha','isha@gmail.com',20,'Latur'), 
 (113,'Aditya','aditya@gmail.com',21,'Sangli'), 
 (114,'Riya','riya@gmail.com',19,'Akola'), 
 (115,'Vikas','vikas@gmail.com',22,'Amravati'); 
 
INSERT INTO instructorinfo (Instructorid,Name,Email,Department) 
VALUES 
 (1,'Dr. Sharma','sharma@gmail.com','CS'), 
 (2,'Dr. Patil','patil@gmail.com','Math'), 
 (3,'Dr. Kulkarni','kulkarni@gmail.com','Physics'), 
 (4,'Dr. Joshi','joshi@gmail.com','Chemistry'), 
 (5,'Dr. Deshmukh','deshmukh@gmail.com','Biology'), 
 (6,'Dr. Mehta','mehta@gmail.com','AI'), 
 (7,'Dr. Rao','rao@gmail.com','Mech'), 
 (8,'Dr. Singh','singh@gmail.com','Civil'), 
 (9,'Dr. Khan','khan@gmail.com','ENTC'), 
 (10,'Dr. Iyer','iyer@gmail.com','Electrical'), 
 (11,'Dr. More','more@gmail.com','Stats'), 
 (12,'Dr. Nair','nair@gmail.com','IT'), 
 (13,'Dr. Jadhav','jadhav@gmail.com','Robotics'), 
 (14,'Dr. Gupta','gupta@gmail.com','DS'), 
 (15,'Dr. Verma','verma@gmail.com','ML'); 
 
INSERT INTO courseinfo(Courseid,Name,Credits,Instructorid) 
VALUES 
 (201,'Java',4,1), 
 (202,'Python',3,2), 
 (203,'DBMS',4,3), 
 (204,'AI Basics',3,4), 
 (205,'DSA',4,5), 
 (206,'Statistics',3,6), 
 (207,'ML',4,7), 
 (208,'OS',4,8), 
 (209,'CN',3,9), 
 (210,'Physics',4,10), 
 (211,'Chemistry',3,11), 
 (212,'Biology',3,12), 
 (213,'Robotics',4,13), 
 (214,'Electrical',4,14), 
 (215,'Civil Design',3,15); 
 
INSERT INTO enrollmentinfo (Enrollmentid,Instructorid,Studentid,Courseid,EnrollmentDate) 
VALUES 
 (301,1,101,201,'2025-01-10'), 
 (302,2,102,202, '2025-01-11'), 
 (303,3,103,203,'2025-01-12'), 
 (304,4,104,204,'2025-01-13'), 
 (305,5,105,205, '2025-01-14'), 
 (306,6,106,206,'2025-01-15'), 
 (307,7,107,207, '2025-01-16'), 
 (308,8,108,208, '2025-01-17'), 
 (309,9,109,209,'2025-01-18'), 
 (310,10,110,210, '2025-01-19'), 
 (311,11,111 ,211,'2025-01-20'), 
 (312,12,112,212,'2025-01-21'), 
 (313,13,113,213,'2025-01-22'), 
 (314,14,114,214,'2025-01-23'), 
 (315,15,115,215, '2025-01-24'); 
 
SELECT*FROM studentinfo; 
SELECT*FROM courseinfo; 
SELECT*FROM instructorinfo; 
SELECT*FROM enrollmentinfo; 
DESC enrollmentinfo; 
 