# 📚 Database SQL Exercises

Welcome to my **Database SQL Exercises** repository! 🚀

This repository contains my SQL practice, queries, and database exercises as I improve my understanding of relational databases and database management.

My goal is to strengthen my SQL skills through hands-on practice and practical database problems.

## 🎯 Learning Objectives

- Understand relational database concepts.
- Create and manage database tables.
- Perform CRUD operations.
- Write SQL queries using different clauses.
- Understand database relationships.
- Practice SQL joins and aggregate functions.
- Learn database normalization.
- Improve query-writing and problem-solving skills.

## 🛠️ Technologies

- **SQL**
- **PostgreSQL**
- **Relational Database Concepts**

## 📂 Repository Structure

```text
Database-sql--exercises/
│
├── Database/
│   ├── SQL practice files
│   ├── Database queries
│   └── Exercises
│
└── README.md
```

*The structure may evolve as I add more exercises.*

## 📖 SQL Topics

| Topic | Description |
|---|---|
| DDL | CREATE, ALTER, DROP |
| DML | INSERT, UPDATE, DELETE |
| DQL | SELECT |
| Filtering | WHERE, AND, OR, IN, BETWEEN |
| Sorting | ORDER BY |
| Grouping | GROUP BY, HAVING |
| Joins | INNER, LEFT, RIGHT, FULL |
| Aggregate Functions | COUNT, SUM, AVG, MIN, MAX |
| Constraints | PRIMARY KEY, FOREIGN KEY, UNIQUE |
| Subqueries | Nested SQL queries |
| Normalization | 1NF, 2NF, 3NF |

## 💡 Why This Repository?

I'm building this repository as part of my journey toward becoming a skilled **Backend Developer**.

Understanding databases and writing efficient SQL queries are essential skills for building reliable and scalable backend applications.

## 📈 Learning Progress

This repository will be continuously updated as I learn new database concepts and solve more SQL exercises.

## 👨‍💻 Author

**Biporshi Chakma**

- GitHub: [@BiporshiChakma](https://github.com/BiporshiChakma)

---

⭐ If you find this repository helpful, consider giving it a star!

**Learning by practicing, improving one query at a time.** 💻




# 📘 SQL Tutorial – Beginner to Advanced

A practical SQL tutorial covering database fundamentals, SQL commands, queries, relationships, joins, functions, and advanced database concepts using **PostgreSQL**.

## 📌 Table of Contents

1. Introduction to SQL
2. Database and Table Creation
3. SQL Data Types
4. Constraints
5. Insert Data
6. Retrieve Data (SELECT)
7. Filtering Data (WHERE)
8. Sorting Data (ORDER BY)
9. Update and Delete
10. Aggregate Functions
11. GROUP BY and HAVING
12. SQL Joins
13. Subqueries
14. Primary Key and Foreign Key
15. Database Relationships
16. Database Normalization
17. Common Table Expressions (CTE)
18. Window Functions
19. Indexes
20. Views

---

## 1. Introduction to SQL

**SQL (Structured Query Language)** is used to communicate with relational databases.

SQL allows us to:
- Create databases and tables.
- Insert, retrieve, update, and delete records.
- Establish relationships between tables.
- Analyze and organize data.

## 2. Create a Database

```sql
CREATE DATABASE company_db;
```

Connect to the database before creating tables.

## 3. Create a Table

```sql
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT,
    salary DECIMAL(10, 2),
    department_id INT
);
```

**Explanation:**
- `SERIAL`: Automatically generates integer IDs.
- `PRIMARY KEY`: Uniquely identifies each record.
- `VARCHAR`: Stores variable-length text.
- `NOT NULL`: Prevents empty values.
- `UNIQUE`: Prevents duplicate values.
- `DECIMAL`: Stores precise numeric values.

## 4. Insert Data

```sql
INSERT INTO employees
(employee_name, email, age, salary, department_id)
VALUES
('Rahim', 'rahim@gmail.com', 25, 35000, 1),
('Karim', 'karim@gmail.com', 28, 45000, 2),
('Sakib', 'sakib@gmail.com', 30, 55000, 1),
('Nadia', 'nadia@gmail.com', 24, 30000, 3);
```

## 5. Retrieve Data – SELECT

Select all columns:

```sql
SELECT * FROM employees;
```

Select specific columns:

```sql
SELECT employee_name, salary
FROM employees;
```

## 6. Filtering Data – WHERE

```sql
SELECT *
FROM employees
WHERE salary > 40000;
```

Other operators:

```sql
-- Equal
SELECT * FROM employees WHERE age = 25;

-- Greater than
SELECT * FROM employees WHERE salary > 30000;

-- Between
SELECT * FROM employees WHERE salary BETWEEN 30000 AND 50000;

-- IN
SELECT * FROM employees WHERE age IN (24, 25, 30);

-- LIKE
SELECT * FROM employees WHERE employee_name LIKE 'S%';

-- AND
SELECT * FROM employees
WHERE age > 25 AND salary > 40000;

-- OR
SELECT * FROM employees
WHERE age = 25 OR age = 30;
```

## 7. Sorting Data – ORDER BY

Ascending order:

```sql
SELECT *
FROM employees
ORDER BY salary ASC;
```

Descending order:

```sql
SELECT *
FROM employees
ORDER BY salary DESC;
```

Limit results:

```sql
SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 2;
```

## 8. Update Data

```sql
UPDATE employees
SET salary = 50000
WHERE employee_id = 1;
```

## 9. Delete Data

Delete a specific record:

```sql
DELETE FROM employees
WHERE employee_id = 4;
```

Delete all records:

```sql
DELETE FROM employees;
```

## 10. Aggregate Functions

Aggregate functions perform calculations on multiple rows.

```sql
-- Count employees
SELECT COUNT(*) FROM employees;

-- Total salary
SELECT SUM(salary) FROM employees;

-- Average salary
SELECT AVG(salary) FROM employees;

-- Highest salary
SELECT MAX(salary) FROM employees;

-- Lowest salary
SELECT MIN(salary) FROM employees;
```

## 11. GROUP BY

GROUP BY groups rows with the same values.

```sql
SELECT department_id, AVG(salary)
FROM employees
GROUP BY department_id;
```

Count employees in each department:

```sql
SELECT department_id, COUNT(*)
FROM employees
GROUP BY department_id;
```

## 12. HAVING

HAVING filters grouped results.

```sql
SELECT department_id, AVG(salary)
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 35000;
```

**Difference:**
- WHERE filters individual rows.
- HAVING filters grouped results.

## 13. SQL Joins

Joins combine data from multiple tables.

First, create a departments table:

```sql
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(50)
);
```

Insert department data:

```sql
INSERT INTO departments (department_name)
VALUES
('IT'),
('HR'),
('Finance');
```

### INNER JOIN

Returns matching records from both tables.

```sql
SELECT employee_name, department_name
FROM employees
INNER JOIN departments
USING (department_id);
```

### LEFT JOIN

Returns all records from the left table and matching records from the right table.

```sql
SELECT employee_name, department_name
FROM employees
LEFT JOIN departments
USING (department_id);
```

### RIGHT JOIN

Returns all records from the right table and matching records from the left table.

```sql
SELECT employee_name, department_name
FROM employees
RIGHT JOIN departments
USING (department_id);
```

### FULL OUTER JOIN

Returns matching and non-matching records from both tables.

```sql
SELECT employee_name, department_name
FROM employees
FULL OUTER JOIN departments
USING (department_id);
```

## 14. Primary Key and Foreign Key

A Primary Key uniquely identifies each record.

A Foreign Key establishes a relationship between tables.

```sql
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(50)
);

CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(50),
    student_id INT REFERENCES students(student_id)
);
```

## 15. Subqueries

A subquery is a query inside another SQL query.

Find employees earning more than the average salary:

```sql
SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);
```

## 16. Database Normalization

Normalization organizes database tables to reduce duplicate data and improve data integrity.

- **1NF:** Each column contains atomic values.
- **2NF:** Must satisfy 1NF and eliminate partial dependencies on candidate keys.
- **3NF:** Must satisfy 2NF and eliminate transitive dependencies of non-key attributes.

## 17. Common Table Expressions (CTE)

CTEs make complex queries easier to read.

```sql
WITH high_salary AS (
    SELECT *
    FROM employees
    WHERE salary > 40000
)
SELECT *
FROM high_salary;
```

## 18. Window Functions

Window functions perform calculations across related rows without combining them into one row.

```sql
SELECT
    employee_name,
    salary,
    RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;
```

## 19. Indexes

Indexes help improve data retrieval performance.

```sql
CREATE INDEX idx_employee_name
ON employees(employee_name);
```

Remove an index:

```sql
DROP INDEX idx_employee_name;
```

## 20. Views

A View is a virtual table based on a SQL query.

```sql
CREATE VIEW employee_details AS
SELECT employee_name, salary
FROM employees;
```

Retrieve data from a view:

```sql
SELECT * FROM employee_details;
```

---

## 🎯 Practice Challenges

Try solving these exercises without looking at the solutions.

1. Find all employees whose salary is greater than 40000.
2. Find the employee with the highest salary.
3. Count the total number of employees.
4. Find the average salary of each department.
5. Display employees with their department names.
6. Find departments having more than one employee.
7. Find employees earning more than the average salary.
8. Display the top three highest-paid employees.
9. Find employees whose names start with 'S'.
10. Rank employees based on their salaries.

## 🚀 Learning Roadmap

| Level | Topics |
|---|---|
| Beginner | SELECT, INSERT, UPDATE, DELETE |
| Intermediate | WHERE, ORDER BY, GROUP BY, HAVING |
| Intermediate | JOIN, Constraints, Relationships |
| Advanced | Subqueries, CTE, Window Functions |
| Advanced | Indexes, Views, Query Optimization |

## 👨‍💻 Author

**Biporshi Chakma**

GitHub: https://github.com/BiporshiChakma

---

⭐ Keep practicing and building real-world database projects!

**Learn SQL. Practice Queries. Build Better Applications.**
