drop database if exists Airlinedb;
create database Airlinedb;
use Airlinedb;

CREATE TABLE Reservation(
    ticket_Id INT PRIMARY KEY,
    passenger_name VARCHAR(100),
    flight_no VARCHAR(20),
    source VARCHAR(50),
    destination VARCHAR(50),
    pilot_name VARCHAR(100)
);

INSERT INTO Reservation VALUES
 (101, 'Rajesh Kumar', 'AI202', 'Mumbai', 'Delhi', 'Captain Arjun Singh'),
 (102, 'Priya Sharma', '6E305', 'Pune', 'Bangalore', 'Captain Neha Verma'),
 (103, 'Amit Patel', 'SG450', 'Ahmedabad', 'Chennai', 'Captain Rohit Nair'),
 (104, 'Sneha Joshi', 'UK820', 'Delhi', 'Kolkata', 'Captain Vikram Mehta'),
(105, 'Rohit Sharma', 'MI101', 'Mumbai', 'Delhi', 'Captain Arjun Singh'),
(106, 'Ishan Kishan', 'MI102', 'Mumbai', 'Chennai', 'Captain Neha Verma'),
(107, 'Suryakumar Yadav', 'MI103', 'Mumbai', 'Bangalore', 'Captain Vikram Mehta'),
(108, 'Hardik Pandya', 'MI104', 'Mumbai', 'Hyderabad', 'Captain Rakesh Nair'),
(109, 'Jasprit Bumrah', 'MI105', 'Mumbai', 'Kolkata', 'Captain Anil Deshmukh'),
(110, 'Tilak Varma', 'MI106', 'Mumbai', 'Ahmedabad', 'Captain Priya Kulkarni'),
(111, 'Tim David', 'MI107', 'Mumbai', 'Jaipur', 'Captain Karan Malhotra'),
(112, 'Arjun Tendulkar', 'MI108', 'Mumbai', 'Lucknow', 'Captain Sneha Joshi'),
(113, 'Piyush Chawla', 'MI109', 'Mumbai', 'Indore', 'Captain Rahul Kapoor'),
(114, 'Dewald Brevis', 'MI110', 'Mumbai', 'Chandigarh', 'Captain Meera Iyer'),
(115, 'Kumar Kartikeya', 'MI111', 'Mumbai', 'Nagpur', 'Captain Sandeep Patil');

select * from Reservation;

drop database Airlinedb;

show databases;

create database Airlinedb;

use Airlinedb;
select * from Reservation;