CREATE DATABASE Company;
use company;

CREATE TABLE employee(Emp_no INT PRIMARY KEY, E_name VARCHAR(30), E_address VARCHAR(30), E_ph_no int(11), Dept_no INT, Dept_name VARCHAR(30),
Job_id INT, Designation VARCHAR(30), Salary INT ,joining_Date DATE);

INSERT into employee VALUES(1,"Mohan","Pune",987654321,10,"Hr",101,"Manager",100000,"2005-01-12")
,(2,"Rahul","Nashik",987654312,20,"Research",102,"Analyst",1300000,"2005-03-22"),
(3,"Nimish","Mumbai",897654322,30,"Devlopment",103,"Developer",500000,"1991-04-21"),
(4,"Advait","Akola",986754323,10,"Hr",104,"clerk",100000,"1981-08-25"),
(5,"Kaushal","Latur",987654211,40,"Devops",105,"Manager",2000000,"2000-05-26");

ALTER TABLE employee ADD COLUMN experience int;

UPDATE Employee set experience=8 WHERE Emp_no=1;
UPDATE Employee set experience=18 WHERE Emp_no=2;
UPDATE Employee set experience=10 WHERE Emp_no=3;
UPDATE Employee set experience=12 WHERE Emp_no=4;




SELECT* FROM employee;

SELECT Emp_no,E_name FROM employee WHERE Designation="Manager";

SELECT * FROM employee WHERE Salary>10000;

SELECT * FROM employee WHERE joining_Date >="1981-12-31" ORDER BY Designation;

SELECT E_name,experience,salary/30 FROM employee WHERE Salary;


SELECT * FROM employee WHERE Designation="clerk" or Designation="analyst";


SELECT * FROM employee WHERE Dept_no=10 or dept_no=20;

SELECT E_name FROM employee WHERE E_name="%s";

SELECT MAX(salary) FROM employee;

SELECT * FROM employee WHERE E_name="%H";

select Sum(salary) from employee;

select AVG(salary) from employee WHERE Dept_name="Hr";

SELECT MIN(salary) AS Min_salray,MAX(salary)  FROM employee;


SELECT DISTINCT salary FROM employee;

SELECT E_name ,left(E_name,5) as fiv_char FROM employee where E_name LIKE'H%';

SELECT* FROM employee WHERE joining_Date ="1981-05-01" OR joining_Date="1981-12-03" OR joining_Date="1981-12-17" OR joining_Date="1980-01-19";





