--CAPSTONE
--SECTION A TABLE
--1 Create a database table named DEPARTMENT
CREATE TABLE DEPARTMENT(
Dept_ID NUMBER PRIMARY KEY,
Dept_Name VARCHAR2(50) UNIQUE NOT NULL,
Location VARCHAR2(50)
);

--2 Create a table named STUDENT
CREATE TABLE STUDENT(
Student_ID NUMBER PRIMARY KEY,
Student_Name VARCHAR2(50) NOT NULL,
Email VARCHAR2(100) UNIQUE,
Phone VARCHAR2(15),
Admission_Date DATE,
Fees NUMBER(10,2),
Dept_ID NUMBER,
FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID)
);

--3 Create a table named COURSE
CREATE TABLE COURSE (
Course_ID NUMBER PRIMARY KEY,
Course_Name VARCHAR2(50),
Duration VARCHAR2(30),
Course_Fee NUMBER(10,2)
);

--4 Create a table named ENROLLMENT
CREATE TABLE ENROLLMENT (
Enrollment_ID NUMBER PRIMARY KEY,
Student_ID NUMBER,
Course_ID NUMBER,
Enrollment_Date DATE,
Marks NUMBER,
FOREIGN KEY (Student_ID) REFERENCES STUDENT(Student_ID),
FOREIGN KEY (Course_ID) REFERENCES COURSE(Course_ID)
);

--5 Alter TABLES
ALTER TABLE STUDENT ADD CONSTRAINT chk_fees CHECK (Fees >= 0);
ALTER TABLE ENROLLMENT ADD CONSTRAINT chk_marks CHECK (Marks BETWEEN 0 AND 100);

--SECTION B DML
--6 Insert 5 dept
INSERT INTO DEPARTMENT VALUES (1, 'IT', 'Chennai');

INSERT INTO DEPARTMENT VALUES (2, 'CSE', 'Bangalore');

INSERT INTO DEPARTMENT VALUES (3, 'ECE', 'Coimbatore');

INSERT INTO DEPARTMENT VALUES (4, 'EEE', 'Madurai');

INSERT INTO DEPARTMENT VALUES (5, 'MECH', 'Trichy');

--7 Insert 10 Students
INSERT INTO STUDENT VALUES (1001, 'Mani', 'mani@gmail.com', '9876543210', DATE '2024-06-10', 35000, 1);

INSERT INTO STUDENT VALUES (1002, 'Arun', 'arun@gmail.com', '9876543211', DATE '2024-06-11', 28000, 2);

INSERT INTO STUDENT VALUES (1003, 'Kumar', 'kumar@gmail.com', '9876543212', DATE '2024-06-12', 40000, 3);

INSERT INTO STUDENT VALUES (1004, 'Ravi', 'ravi@gmail.com', '9876543213', DATE '2024-06-13', 25000, 4);

INSERT INTO STUDENT VALUES (1005, 'Priya', 'priya@gmail.com', '9876543214', DATE '2024-06-14', 32000, 5);

INSERT INTO STUDENT VALUES (1006, 'Kiran', 'kiran@gmail.com', '9876543215', DATE '2024-06-15', 30000, 1);

INSERT INTO STUDENT VALUES (1007, 'Vijay', 'vijay@gmail.com', '9876543216', DATE '2024-06-16', 45000, 2);

INSERT INTO STUDENT VALUES (1008, 'Ajay', 'ajay@gmail.com', '9876543217', DATE '2024-06-17', 27000, 3);

INSERT INTO STUDENT VALUES (1009, 'Divya', 'divya@gmail.com', '9876543218', DATE '2024-06-18', 38000, 4);

INSERT INTO STUDENT VALUES (1010, 'Suresh', 'suresh@gmail.com', '9876543219', DATE '2024-06-19', 29000, 5);
SELECT * FROM STUDENT;

--8 Insert 5 courses
INSERT INTO COURSE VALUES (101, 'Java', '3 Months', 10000);

INSERT INTO COURSE VALUES (102, 'Python', '2 Months', 8000);

INSERT INTO COURSE VALUES (103, 'SQL', '2 Months', 7000);

INSERT INTO COURSE VALUES (104, 'Angular', '3 Months', 12000);

INSERT INTO COURSE VALUES (105, 'Cloud Computing', '4 Months', 15000);
SELECT * FROM COURSE;

--9 Insert 15 enrollments
INSERT INTO ENROLLMENT VALUES (5001, 1001, 101, DATE '2024-07-01', 85);
INSERT INTO ENROLLMENT VALUES (5002, 1002, 102, DATE '2024-07-02', 90);
INSERT INTO ENROLLMENT VALUES (5003, 1003, 103, DATE '2024-07-03', 75);
INSERT INTO ENROLLMENT VALUES (5004, 1004, 104, DATE '2024-07-04', 80);
INSERT INTO ENROLLMENT VALUES (5005, 1005, 105, DATE '2024-07-05', 95);
INSERT INTO ENROLLMENT VALUES (5006, 1006, 101, DATE '2024-07-06', 88);
INSERT INTO ENROLLMENT VALUES (5007, 1007, 102, DATE '2024-07-07', 78);
INSERT INTO ENROLLMENT VALUES (5008, 1008, 103, DATE '2024-07-08', 92);
INSERT INTO ENROLLMENT VALUES (5009, 1009, 104, DATE '2024-07-09', 70);
INSERT INTO ENROLLMENT VALUES (5010, 1010, 105, DATE '2024-07-10', 82);
INSERT INTO ENROLLMENT VALUES (5011, 1001, 102, DATE '2024-07-11', 89);
INSERT INTO ENROLLMENT VALUES (5012, 1002, 103, DATE '2024-07-12', 76);
INSERT INTO ENROLLMENT VALUES (5013, 1003, 104, DATE '2024-07-13', 91);
INSERT INTO ENROLLMENT VALUES (5014, 1004, 105, DATE '2024-07-14', 84);
INSERT INTO ENROLLMENT VALUES (5015, 1005, 101, DATE '2024-07-15', 87);
SELECT * FROM ENROLLMENT;

--10 Update the fees of students belonging to a particular department by increasing them by 10%
UPDATE STUDENT
SET Fees = Fees + (Fees * 10 / 100)
WHERE Dept_ID = 1;

--11 Delete the enrollment record of a particular student.
DELETE FROM ENROLLMENT
WHERE Enrollment_ID = 5001;

--SECTION C QUERY

--12 Display all students whose fees are greater than ₹30,000.
SELECT * FROM STUDENT
WHERE Fees > 30000;

--13 Display students whose names start with the letter 'A'.
SELECT * FROM STUDENT
WHERE Student_Name LIKE 'A%';

--14 Display students admitted between two specified dates.
SELECT * FROM STUDENT
WHERE Admission_Date BETWEEN DATE '2024-06-01' AND DATE '2024-06-30';

--15 Display students belonging to departments 10, 20, or 30 using the IN operator.(i am using 1,2,3)
SELECT * FROM STUDENT
WHERE Dept_ID IN (1, 2, 3);

--16 Display students whose fees are not between 20,000 and 50,000.
UPDATE STUDENT
SET Fees = 90000
WHERE Dept_ID = 1;
-- doing update coz i entered values on that range
SELECT * FROM STUDENT
WHERE Fees NOT BETWEEN 20000 AND 50000;

--17 Display students whose names contain the letter 'a'.
SELECT * FROM STUDENT
WHERE Student_Name LIKE '%a%';

--18 Display students who have not enrolled in any course.
UPDATE ENROLLMENT
SET Student_ID = 1009
WHERE Enrollment_ID = 5010;
--again updating coz i enrolled all students , i make stid 1010 as not enrolled
SELECT * FROM STUDENT
WHERE Student_ID NOT IN (
SELECT Student_ID FROM ENROLLMENT
);


--19 Display the total number of students in each department.
SELECT Dept_ID, COUNT(*) AS Total_Students FROM STUDENT
GROUP BY Dept_ID;

--20 Display the average fees paid by students in each department.
SELECT Dept_ID, AVG(Fees) AS Average_Fees FROM STUDENT
GROUP BY Dept_ID;

--21 Display departments having more than 3 students using HAVING.
UPDATE STUDENT
SET Dept_ID = 2
WHERE Fees BETWEEN 24000 AND 31000;
--another updation to put dept 2 count more than 3
SELECT Dept_ID, COUNT(*) AS Total_Students FROM STUDENT
GROUP BY Dept_ID
HAVING COUNT(*) > 3;

--22 Display the highest, lowest, and average course fees.
SELECT MAX(Course_Fee) AS Highest_Fee, 
MIN(Course_Fee) AS Lowest_Fee,
AVG(Course_Fee) AS Average_Fee
FROM COURSE;

--SECTION D JOINS
--23 Display student names along with their department names using INNER JOIN.
SELECT S.Student_Name, D.Dept_Name
FROM STUDENT S
INNER JOIN DEPARTMENT D
ON S.Dept_ID = D.Dept_ID;

--24 Display all departments, including departments that do not have students, using LEFT JOIN.
SELECT D.Dept_ID, D.Dept_Name, S.Student_Name
FROM DEPARTMENT D
LEFT JOIN STUDENT S
ON D.Dept_ID = S.Dept_ID;

--25 Display student names, course names, and enrollment dates.
SELECT S.Student_Name, C.Course_Name, E.Enrollment_Date
FROM STUDENT S
INNER JOIN ENROLLMENT E
ON S.Student_ID = E.Student_ID
INNER JOIN COURSE C
ON E.Course_ID = C.Course_ID;

--26 Display students who scored more than 80 marks in any course.
SELECT S.Student_ID, S.Student_Name
FROM STUDENT S
INNER JOIN ENROLLMENT E
ON S.Student_ID = E.Student_ID
WHERE E.Marks > 80;

--27 Display students whose fees are greater than the average fees of all students.
SELECT * FROM STUDENT
WHERE Fees > (
SELECT AVG(Fees) FROM STUDENT
);

--30 Display courses whose course fee is greater than the average course fee.
SELECT * FROM COURSE
WHERE Course_Fee > (
SELECT AVG(Course_Fee) FROM COURSE
);

--SECTION E

CREATE TABLE EMPLOYEE (
    Emp_ID NUMBER PRIMARY KEY,
    Emp_Name VARCHAR2(50),
    Department VARCHAR2(30),
    Salary NUMBER(10,2)
);


INSERT INTO EMPLOYEE VALUES (1, 'Arun', 'IT', 50000);

INSERT INTO EMPLOYEE VALUES (2, 'Bina', 'HR', 35000);

INSERT INTO EMPLOYEE VALUES (3, 'Charan', 'IT', 60000);

INSERT INTO EMPLOYEE VALUES (4, 'Divya', 'HR', 40000);

INSERT INTO EMPLOYEE VALUES (5, 'Eshan', 'Sales', 30000);

INSERT INTO EMPLOYEE VALUES (6, 'Farah', 'Sales', 45000);

INSERT INTO EMPLOYEE VALUES (7, 'Gopal', 'IT', 55000);

COMMIT;


SELECT * FROM EMPLOYEE;

--Find the total salary of all employees.
SELECT SUM(Salary) AS Total_Salary
FROM EMPLOYEE;

--Find the average salary of employees.
SELECT AVG(Salary) AS Average_Salary
FROM EMPLOYEE;

--Find the maximum and minimum salary.
SELECT MAX(Salary) AS Maximum_Salary,
MIN(Salary) AS Minimum_Salary
FROM EMPLOYEE;

--SECTION F set operators
CREATE TABLE STUDENT_2025 (
    Student_ID NUMBER PRIMARY KEY,
    Student_Name VARCHAR2(50)
);

INSERT INTO STUDENT_2025 VALUES (101, 'Anu');
INSERT INTO STUDENT_2025 VALUES (102, 'Ravi');
INSERT INTO STUDENT_2025 VALUES (103, 'Priya');
INSERT INTO STUDENT_2025 VALUES (104, 'Kiran');

CREATE TABLE STUDENT_2026 (
    Student_ID NUMBER PRIMARY KEY,
    Student_Name VARCHAR2(50)
);

INSERT INTO STUDENT_2026 VALUES (103, 'Priya');
INSERT INTO STUDENT_2026 VALUES (104, 'Kiran');
INSERT INTO STUDENT_2026 VALUES (105, 'Sneha');
INSERT INTO STUDENT_2026 VALUES (106, 'Rahul');

COMMIT;

--a UNION – Display all students from both tables without duplicates.
SELECT * FROM STUDENT_2025
UNION
SELECT * FROM STUDENT_2026;

--b UNION ALL – Display all records including duplicates.
SELECT * FROM STUDENT_2025
UNION ALL
SELECT * FROM STUDENT_2026;

--c INTERSECT – Display students common to both tables.
SELECT * FROM STUDENT_2025
INTERSECT
SELECT * FROM STUDENT_2026;

--d MINUS – Display students present in STUDENT_2025 but not in STUDENT_2026.
SELECT * FROM STUDENT_2025
MINUS
SELECT * FROM STUDENT_2026;

--e Display students present in STUDENT_2026 but not in STUDENT_2025.
SELECT * FROM STUDENT_2026
MINUS
SELECT * FROM STUDENT_2025;





