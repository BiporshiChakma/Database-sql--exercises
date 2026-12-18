CREATE TABLE students(
  student_id SERIAL PRIMARY KEY,
  first_name VARCHAR(50) not null,
  last_name VARCHAR(50) not null,
  age INT,
  grade CHAR(2),
  course VARCHAR(50),
  email VARCHAR(100) unique,
  dob DATE,
  blood_group VARCHAR(5),
  country VARCHAR(50)
);


INSERT INTO students (
    first_name,
    last_name,
    age,
    grade,
    course,
    email,
    dob,
    blood_group,
    country
)
VALUES
('Rahim', 'Ahmed', 20, 'A+', 'Computer Science', 'rahim.ahmed@gmail.com', '2005-03-15', 'A+', 'Bangladesh'),

('Karim', 'Hasan', 22, 'B+', 'Mathematics', 'karim.hasan@gmail.com', '2003-07-22', 'B+', 'Bangladesh'),

('Sakib', 'Hossain', 21, 'A', 'Physics', 'sakib.hossain@gmail.com', '2004-01-10', 'O+', 'Bangladesh'),

('Nusrat', 'Jahan', 19, 'A+', 'Biology', 'nusrat.jahan@gmail.com', '2006-05-18', 'AB+', 'Bangladesh'),

('Ayesha', 'Akter', 23, 'B', 'Chemistry', 'ayesha.akter@gmail.com', '2002-09-12', 'O-', 'Bangladesh'),

('Tanvir', 'Islam', 24, 'A', 'Computer Science', 'tanvir.islam@gmail.com', '2001-02-25', 'B+', 'Bangladesh'),

('Sadia', 'Rahman', 20, 'A+', 'English', 'sadia.rahman@gmail.com', '2005-11-08', 'A-', 'Bangladesh'),

('Mehedi', 'Hasan', 22, 'B+', 'Information Technology', 'mehedi.hasan@gmail.com', '2003-04-17', 'O+', 'Bangladesh'),

('Fahim', 'Chowdhury', 21, 'A', 'Software Engineering', 'fahim.chowdhury@gmail.com', '2004-06-20', 'AB+', 'Bangladesh'),

('Sumaiya', 'Islam', 19, 'B', 'Business Administration', 'sumaiya.islam@gmail.com', '2006-08-14', 'B-', 'Bangladesh'),

('Arif', 'Hossain', 25, 'A+', 'Economics', 'arif.hossain@gmail.com', '2000-12-05', 'A+', 'India'),

('Mim', 'Akter', 20, 'A', 'Computer Science', 'mim.akter@gmail.com', '2005-01-30', 'O+', 'Bangladesh'),

('Sabbir', 'Ahmed', 23, 'B+', 'Electrical Engineering', 'sabbir.ahmed@gmail.com', '2002-03-19', 'B+', 'Pakistan'),

('Jannatul', 'Ferdous', 21, 'A+', 'Psychology', 'jannatul.ferdous@gmail.com', '2004-10-11', 'AB-', 'Bangladesh'),

('Rifat', 'Karim', 22, 'B', 'Civil Engineering', 'rifat.karim@gmail.com', '2003-07-07', 'O-', 'Bangladesh'),

('Anika', 'Sultana', 19, 'A', 'English', 'anika.sultana@gmail.com', '2006-02-16', 'A+', 'Nepal'),

('Imran', 'Khan', 24, 'A+', 'Mechanical Engineering', 'imran.khan@gmail.com', '2001-05-21', 'B+', 'Pakistan'),

('Tania', 'Rahman', 20, 'B+', 'Marketing', 'tania.rahman@gmail.com', '2005-09-09', 'O+', 'Bangladesh'),

('Rakib', 'Hasan', 21, 'A', 'Computer Science', 'rakib.hasan@gmail.com', '2004-12-13', 'AB+', 'Bangladesh'),

('Farzana', 'Akter', 23, 'A+', 'Finance', 'farzana.akter@gmail.com', '2002-06-28', 'A-', 'Bangladesh'),

('Shakil', 'Ahmed', 22, 'B', 'Statistics', 'shakil.ahmed@gmail.com', '2003-11-15', 'O+', 'India'),

('Mahi', 'Chowdhury', 20, 'A+', 'Software Engineering', 'mahi.chowdhury@gmail.com', '2005-04-03', 'B-', 'Bangladesh'),

('Nayeem', 'Islam', 25, 'B+', 'Physics', 'nayeem.islam@gmail.com', '2000-08-19', 'A+', 'Bangladesh'),

('Priya', 'Das', 19, 'A', 'Biotechnology', 'priya.das@gmail.com', '2006-07-25', 'O+', 'India'),

('Asif', 'Mahmud', 21, 'A+', 'Information Technology', 'asif.mahmud@gmail.com', '2004-09-30', 'AB+', 'Bangladesh'),

('Lubna', 'Begum', 22, 'B', 'Chemistry', 'lubna.begum@gmail.com', '2003-01-14', 'B+', 'Bangladesh'),

('Shuvo', 'Roy', 23, 'A', 'Mathematics', 'shuvo.roy@gmail.com', '2002-04-22', 'O-', 'Bangladesh'),

('Rumana', 'Islam', 20, 'A+', 'Business Administration', 'rumana.islam@gmail.com', '2005-06-12', 'A+', 'Nepal'),

('Hasib', 'Uddin', 24, 'B+', 'Computer Science', 'hasib.uddin@gmail.com', '2001-10-05', 'B+', 'Bangladesh'),

('Nabila', 'Khan', 21, 'A', 'Software Engineering', 'nabila.khan@gmail.com', '2004-03-27', 'AB-', 'Bangladesh');

--select
select * from students;

select first_name, age, course from students;

--column alias
select first_name as "First Name" age as user_age from students;


--sorting
select
first_name, blood_group,country,age 
from students
order by age;

--distinct
select distinct country from students;

select * from students
where country = 'India';

--select student blood = A+
select * from students
where blood_group = 'A+';

select * from students
where blood_group = 'A+' or blood_group = 'O-';


--comparision operator 
--select students older than 20 
select * from students
where age >= 20;

select * from students
where country !='Nepal'

--between
select * from students
where age between 21 and 22;


--in sortcut of long time uses of or
select * from students
where country in ('Bangladesh','Nepal','India');


--select students whose first name starts with 'A'
select *  from students
where first_name like 'A%'

select *  from students
where first_name like '%a'


--Not
--select students who are not from Bangladesh
--select students whose grade is not 'A'

select * from students
where not country = 'Bangladesh'

--Scaler function
-- upper, lower,concat,length

select upper(first_name), first_name,age from students

--Aggregate function
--avg,max,min,sum,count





