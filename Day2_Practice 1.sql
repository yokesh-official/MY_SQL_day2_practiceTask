create database day2_practice;
use day2_practice;
create table students(
rollno INT,
Name VARCHAR(50),
Age INT,
Department VARCHAR (30),
Marks int
);
insert into students values
(101, 'Arun', 18, 'CSE', 85),
(102, 'Priya', 19, 'ECE', 92),
(103, 'Kavin', 18, 'IT', 76),
(104, 'Divya', 20, 'CSE', 88),
(105, 'Ravi', 19, 'ECE', 92);

SELECT * FROM Students;
select distinct department from students;
select Name, Marks from Students order by Marks DESC;
select * from students limit 3;
select Department, count(*) AS TOTALSTUDENTS
from students
group by Department;
select Department, count(*) AS TOTALSTUDENTS
from students
group by Department
having count(*)>1;
select count(*) AS totsl_students
from students;
select sum(Marks) from students;
select avg(marks) from students;
select max(Marks) from students;
select min(Marks) from students;
select MAX(marks) AS highest_marks,
       MIN(marks) AS lowest_marks
FROM students;
create table Departments (
deptID INT primary key,
deptName VARCHAR(50)
);
create table studentdetails(
 RollNo INT PRIMARY KEY,
    Name VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);
insert into Departments (DeptID, DeptName) values
(1,'CSE'),
(2,'ECE'),
(3,'IT');
insert into studentdetails (RollNo, Name, DeptID) values
(101,'Arun',1),
(102,'prya',2),
(103,'hari',3);
INSERT INTO studentdetails (RollNo, Name, DeptID) VALUES (101, 'Kavin', 2);
INSERT INTO studentdetails (RollNo, Name, DeptID) VALUES (104, 'Divya', 99);
