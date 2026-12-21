
CREATE TABLE departsments(
  departsment_id SERIAL PRIMARY KEY,
  departsment_name VARCHAR(50)
)

CREATE TABLE employees(
  employee_id SERIAL PRIMARY KEY,
  employee_name VARCHAR(50),
  department_id INT REFERENCES departsments (department_id),
  salary DECIMAL(10,2),
  hire_date DATE
)


INSERT INTO departsments (department_name)
VALUES
('Information Technology'),
('Human Resources'),
('Finance'),
('Marketing'),
('Sales'),
('Customer Support'),
('Operations'),
('Research and Development'),
('Administration'),
('Engineering');



INSERT INTO employees (employee_name, department_id, salary, hire_date)
VALUES
('Rahim Ahmed', 1, 55000.00, '2023-01-15'),
('Karim Hasan', 2, 42000.00, '2022-06-10'),
('Sakib Hossain', 3, 65000.00, '2021-03-20'),
('Nusrat Jahan', 4, 48000.00, '2023-08-05'),
('Tanvir Islam', 5, 45000.00, '2022-11-12'),
('Sumaiya Akter', 6, 38000.00, '2024-02-01'),
('Fahim Chowdhury', 7, 52000.00, '2021-09-18'),
('Mehedi Hasan', 8, 70000.00, '2020-05-25'),
('Ayesha Rahman', 9, 40000.00, '2024-04-15'),
('Imran Hossain', 10, 60000.00, '2022-12-01');

--Inner join to retrieve employee and department information
select * from employees
inner join departsments on
  employees.department_id = departsments.department_id

-- 2. show Department Name with Avg salary

select department_name,round(avg(salary)) from employees
inner join departsments using(department_id)
group by department_name


--count  employees in each department

select department_name,count(*) from employees inner join departsments using(department_id) group by department_name

--find the department name with the highest avg salary
select department_name, avg(salary) as avg_salary from employees
join departsments 
  using(department_id) 
  group by department_name order by avg_salary desc limit 1


--count Employee hired each year

select extract(year from hire_date) as hired_year,count(*) from employees
group by hired_year

--Find which employee gets the highest salary
select * from employees
where salary = (select max(salary) from employees)

--avg + salary
select * from employees
where salary > (select avg(salary) from employees)

create function emp_count()
returns int
language sql
as 
$$
  select count(*) from employees
$$
select emp_count()


--procedure

create procedure 
delete_emp_byid (emp_id int) language plpgsql as $$
  begin
delete from employees where id = emp_id;
  end;
$$

call delete_emp_hyid(6)



create procedure increse_low_salary(departsments varchar(50))
language plpgsql
as 
$$
  declare
  avg_salary in
  begin
  select avg(salary) from employees
  where department = department_name
  end;
$$


create table employee_logs(
  id serial primary key,
  emp_id int,
  action varchar(25),
  action_time timestamp default now()
)

create trigger save_empoyee_delete_logs
after delete
on employees
for each row
execute function function_name()
