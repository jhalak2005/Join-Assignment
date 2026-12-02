CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;
CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50),
location VARCHAR(50)
);
CREATE TABLE employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50),
department_id INT,
salary DECIMAL(10,2),
manager_id INT,
FOREIGN KEY (department_id)
REFERENCES departments(department_id),
FOREIGN KEY (manager_id)
REFERENCES employees(employee_id)
);
INSERT INTO departments (department_id, department_name, location) VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees (employee_id, employee_name, department_id, salary, manager_id) VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);

-- 1.  HR wants employee who belong to a department . Display their names and department.
select e.employee_name, d.department_name
from employees e
inner join departments d
on e.department_id=d.department_id;

-- 2. HR wants every employees, including those without a department
select  e.employee_name, d.department_name
from employees e 
left join departments d 
on e.department_id=d.department_id;

-- 3.Management wants every department ,including empty departments, with employee names.
select   e.employee_name, d.department_name
from employees e
left join departments d 
on e.department_id=d.department_id;

-- 4. Find employees who have not been assigned any department.
select*
from employees 
where department_id is null;

-- 5.Find department that have no employee.
select d.department_name,e.employee_name
from employees e
left join departments d 
on e.department_id=d.department_id
where e.employee_id is  null;

-- 6.Find employees working in noida-based deapartment.
select e.employee_name,d.department_name
from employees e
inner join departments d
on  e.department_id=d.department_id
where d.location ='noida';

-- 7. Find IT employees more than 55,000.
select e.employee_name,d.department_name
from employees e
inner join departments d
on e.department_id=d.department_id
where e.salary >55000;

-- 8.show eamployee name department names and salaries ,highest salary first.
select e.employee_name,d.department_name,e.salary
from employees e
inner join departments d
on  e.department_id=d.department_id 
order by e.salary desc;

-- 9. Display every possible employee-department pairing for a planning exercise.
select e.employee_name,d.department_name
from employees e
cross join departments d;

-- 10. show all employee and departments, including unmatched records on both sides.
select e.employee_name,d.department_name
from employees e
left join departments d
on e.department_id=d.department_id
union 
  select e.employee_name,d.department_name
  from employees e
  right join departments d
  on e.department_id=d.department_id;

-- 11. Count employees in each department,including empty departments
select d.department_name,count(e.employee_id)as total_employees
from departments d 
left join employees e
on d.department_id=e.department_id
group by d.department_name;

-- 12. Each departments total salary expense,showing zero for empty departments
select d.department_name;

-- 13. Departments with at least two employees
select d.department_name,count(e.employee_id)as total_employees
from departments d
join employees e
on d.department_id=e.department_id
group by d.department_name
having count(e.employee_id) >=2;

-- 14. Average salary for each department with employees
select d.department_name,avg(e.salary)as average_salary
from departments d
join employees e
on d.department_id=e.department_id
group by d.department_name;

-- 15. Highest-paid employee(s) in each department,including ties
select e.employee_name,d.department_name,e.salary
from employees e
join departments d
on d.department_id=e.department_id
where e.salary=
			(select max(e.salary)
            from employees e2
            where e2.department_id=e.department_id);

-- 16. Employees earning more than their department average 
select e.employee_name,e.salary,d.department_name
from employees e
join departments d
on e.department_id=d.department_id
where e.salary >(select avg(e2.salary)
				 from employees e2
                 where e2.department_id=e.department_id)
                 
-- 17. Every employee with their manager's name, including employees without a manager(Self join)
select e.employee_name as employee,m.employee_name as manager 
from employees e
left join employees m
on e.manager_id=m.employee_id;

-- 18. Pairs of employees working in the same departmant without duplicate or reversed pairs
select e1.employee_name as employee1,e2.employee_name as employee2,e1.department_id
from employees e1
join employees e2
on e1.department_id=e2.department_id and e1.employee_id <e2.employee_id;


