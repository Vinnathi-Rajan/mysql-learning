-- SQL PRACTICE QUESTIONS

use company;

create table employees
(
emp_id int primary key,
name varchar(50),
department varchar(50),
salary int,
city varchar(50),
bonus int
);


insert into employees values
(101, "Arun", "IT", 50000, "Chennai", 5000),
(102, "Priya", "HR", 45000, "Bangalore", NULL),
(103, "Rahul", "IT", 60000, "Bangalore", 7000),
(104, "Divya", "Sales", 40000, "Chennai", 4000),
(105, "Kiran", "IT", 55000, "Hyderabad", NULL)
;

SELECT * FROM employees ;
-- *********************************************************************************
-- A. WHERE
-- 1. Display all employees who work in the IT department.  
select * from employees 
where department = 'IT';

-- 2. Display employees whose salary is greater than 50,000.    
select * from employees 
where salary > 50000;

-- 3. Display employees whose salary is less than 50,000.
select * from employees 
where salary < 50000;

-- 4. Display employees who live in Chennai.
select * from employees
where city = "Chennai";

-- 5. Display employees whose salary is exactly 45,000.  
select * from employees
where salary =45000;

-- **********************************************************************************
-- B. AND 
-- 6. Display employees who work in IT AND have a salary greater than 50,000.  
SELECT * FROM  employees 
where department = 'IT' and salary > 50000;

-- 7. Display employees who live in Bangalore AND have a salary greater than 50,000.  

select * from employees 
where city = 'Bangalore' and salary>50000;

-- 8. Display employees who work in IT AND live in Bangalore.  
select * from employees
where department ='IT' and city = 'Bangalore';

-- ************************************************************************************
-- C. OR 
-- 9. Display employees who work in IT OR HR.  
select * from employees 
where department = 'IT' or department = 'HR';

-- 10. Display employees who live in Chennai OR Bangalore.  
select * from employees
where city = 'Chennai' or city = 'Bangalore';

-- 11. Display employees whose salary is 40,000 OR 60,000.  
select * from employees 
where salary = 40000 or salary = 60000;

-- **************************************************************************************
-- D. NOT 
-- 12. Display employees who are not working in IT.  
select * from employees 
where not department = 'IT';

-- 13. Display employees who are not from Chennai.  
select * from employees 
where not city = 'chennai';

-- 14. Display employees whose salary is not 50,000.  
select * from employees
where not salary = 50000;

-- ***************************************************************************************
-- E. BETWEEN 
-- 15. Display employees whose salary is between 40,000 and 50,000.  
select * from employees
where salary between 40000 and 50000;

-- 16. Display employees whose salary is between 45,000 and 60,000.  
select * from employees
where salary between 45000 and 60000;

-- 17. Display employees whose emp_id is between 102 and 104.  

select * from employees 
where emp_id between 102 and 104;

-- ***************************************************************************************
-- F. IN 
-- 18. Display employees who are from Chennai, Bangalore, or Hyderabad using IN.  
select * from employees 
where city IN('Chennai', 'Bangalore', 'Hyderabad');

-- 19. Display employees who work in IT or Sales using IN.  
select * from employees
where department in ('IT', 'Sales');

-- 20. Display employees whose salary is 40,000, 50,000, or 60,000 using IN. 
select * from employees 
where salary in (40000, 50000,60000);

-- ***************************************************************************************
-- G. LIKE 
-- 21. Display employees whose name starts with 'A'.  
select * from employees
where name like 'A%';

-- 22. Display employees whose name starts with 'P'. 
select * from employees 
where name like 'p%';
 
-- 23. Display employees whose name ends with 'n'.  
select * from employees 
where name like '%n';

-- 24. Display employees whose name contains 'i'. 
select * from employees
where name like '%i%';
 
-- 25. Display employees whose city contains 'a'. 
select * from employees 
where city like '%a%';

-- ******************************************************************************************
-- H. Wildcards % and _ 
-- 26. Using %, find employees whose names start with 'A'.  
select *from employees 
where name like 'A%';

-- . Using %, find employees whose names end with 'a'.  
select * from employees
where name like '%a';

-- 28. Using %, find employees whose names contain 'ra'.  
select * from employees
where name like '%ra%';

-- 29. Using _, find employees whose name has exactly 4 characters. 
select * from employees 
where name like '____';
 
-- 30. Using _, find employees whose name starts with 'A' and has exactly 4 characters.  
select * from employees 
where name like 'A___';

-- **************************************************************************************
-- I. IS NULL 
-- 31. Display employees whose bonus is NULL. 
 select * from employees
 where bonus is null;
 
-- 32. Display the names of employees who do not have a bonus.  
select name from employees 
where bonus is null;

-- ***************************************************************************************
-- J. IS NOT NULL 
-- 33. Display employees whose bonus is NOT NULL.  
select * from employees 
where bonus is not null;

-- 34. Display the names and bonus of employees who have received a bonus. 
select name, bonus from employees
where bonus is not null;

-- *****************************************************************************************
-- K. ORDER BY 
-- 35. Display all employees sorted by salary.  
select * from employees
order by salary;

-- 36. Display all employees sorted by salary in ascending order.  
select * from employees 
order by salary asc;

-- 37. Display all employees sorted by salary in descending order.  
select * from employees
order by salary desc;
 
-- 38. Display employees sorted by name in ascending order.  
select * from employees
order by name asc;

-- 39. Display employees sorted by name in descending order.  
select * from employees
order by name desc;

-- 40. Display employees sorted by department ascending and salary descending.  
select * from employees 
order by department asc, salary desc;

-- ***************************************************************************************
-- L. Aggregate Functions 
-- COUNT() 
-- 41. Find the total number of employees.  
select count(*) from employees;

-- 42. Find the number of employees who have a bonus.  
select count(bonus) as Num_of_bonus from employees;

-- 43. Find the number of employees in the IT department.  
select count(department) as Num_of_IT_Employee from employees
where department = 'IT';

-- *************************************************************************************
-- SUM() 
-- 44. Find the total salary of all employees.  
select sum(salary) as Total_Salary_of_all from employees;

-- 45. Find the total bonus given to employees.  
select sum(bonus) as Total_Bonus_of_all from employees;

-- ************************************************************************************
-- AVG() 
-- 46. Find the average salary of all employees.
select avg(salary) as Average_salary_of_all from employees;
  
-- 47. Find the average salary of IT employees. 
select avg (salary) as  Average_salary_of_IT from employees
where department = 'IT';

-- *************************************************************************************
-- MIN() 
-- 48. Find the lowest salary.  
select min(salary) as Lowest_Salary_of_all from employees; 

-- 49. Find the lowest bonus.  
select min(bonus) as Lowest_Bonus_of_all from employees; 

-- ***************************************************************************************
-- MAX() 
-- 50. Find the highest salary.
select max(salary) from employees;
  
-- 51. Find the highest bonus. 
select max(bonus) from employees;

-- ***************************************************************************************
-- M. GROUP BY 
-- 52. Find the number of employees in each department.  
select department,count(*)as total_count from employees
group by department;

-- 53. Find the total salary for each department. 
select department, sum(salary) as sum_of_salary from employees
group by department;
 
-- 54. Find the average salary for each department.
select department, avg(salary) as avg_of_salary from employees
group by department;
  
-- 55. Find the minimum salary for each department.  
select department , min(salary) as min_of_salary from employees
group by department;
-- 56. Find the maximum salary for each department.  
select department, max(salary) as max_of_salary  from employees
group by department;

-- 57. Find the number of employees in each city.  
select city, count(city) as total_num_of_emp from employees
group by city;

-- 58. Find the total salary for each city.  
select city, sum(salary)  as sum_of_salary from employees
group by city;

-- ***************************************************************************************
-- N. HAVING 
-- 59. Display departments having more than 1 employee. 
select department,count(*)as total_count from employees
group by department
having count(department)>1;

-- 60. Display departments whose total salary is greater than 100,000. 
select department, sum(salary) as sum_of_salary  from employees
group by department
having sum(salary) > 100000; 

-- 61. Display departments whose average salary is greater than 50,000.  
select department,avg(salary) as avg_of_salary from employees
group by department
having avg(salary)> 50000;

-- 62. Display departments whose maximum salary is greater than 55,000. 
select department, max(salary) from employees
group by department
having max(salary) > 55000; 

-- 63. Display cities having more than 1 employee.  
select city, count(*) from employees
group by city
having count(city)>1;

-- ****************************************************************************************
-- 64. Find the employees from IT whose salary is greater than 50,000, and sort the result by salary in descending order.  
select * from employees
where department = 'IT' and salary >50000
order by salary desc;

-- 65. Find the average salary of each department and display only departments where the average salary is greater than 45,000. 
select department, avg(salary) as avg_salary from employees
group by department 
having avg(salary)>45000;

-- 66. Find the total salary of each department and sort the result from highest to lowest total salary.  
select department , sum(salary) as sum_of_salary from employees
group by department
order by sum(salary) desc;

-- 67. Find the number of employees in each city and display only cities having more than 1 employee.  
select city, count(*) from employees
group by city
having count(*)>1;

-- 68. Display employees whose salary is between 45,000 and 60,000, and sort them by salary in descending order.  
select * from employees
where salary between 45000 and 60000
order by salary desc;

-- 69. Display employees who are from Chennai or Bangalore, and whose salary is greater than 40,000. 
select * from employees
where city in('Chennai','Bangalore') and salary > 40000;
 
-- 70. Find the highest salary in each department and display the result in descending order of highest salary.
select department, max(salary) as max_salary from employees
group by department
order by max_salary desc;