# University Course Management System using PostgreSQL

University Course Management System using PostgreSQL | Relational Database Design, CRUD Operations, Joins, Subqueries, Aggregate Functions and Window Functions.

## 📌 Project Overview

The **University Course Management System** is a SQL-based database project developed using PostgreSQL. It focuses on managing and retrieving information within a university database environment.

The database covers key university entities, including students, courses, instructors, enrollments and departments.

The project demonstrates practical SQL skills, starting with basic database operations and progressing to more advanced techniques such as joins, subqueries, aggregate functions, date functions, string manipulation and window functions.

[View SQL Script](University%20Course%20Management%20System_Assignment_1.sql)

### 📄 SQL Source Code

The complete SQL script containing database creation, table creation, sample data and analytical queries is available below.

[View SQL Script](./University%20Course%20Management%20System_Assignment_1.sql)

## 🎯 Project Objectives

- Design and manage a relational database using PostgreSQL.
- Perform CRUD operations (Create, Read, Update and Delete).
- Retrieve and filter records using SELECT, WHERE, ORDER BY and LIMIT.
- Analyze records using aggregate functions.
- Group and filter aggregated results using GROUP BY and HAVING.
- Retrieve related information using INNER JOIN and LEFT JOIN.
- Solve data retrieval problems using subqueries.
- Apply date and string manipulation functions.
- Calculate running totals using window functions.
- Implement conditional logic using CASE statements.
- Understand relationships and constraints within a relational database.

## 🛠️ Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| PostgreSQL | Relational database management |
| SQL | Database creation, manipulation and querying |
| pgAdmin | Database administration and query execution |
| GitHub | Project documentation and version control |

## 🗄️ Database Overview

The project uses a university database structure containing the following key entities:

| Table / Entity | Purpose |
|---|---|
| Students | Stores student-related information |
| Courses | Maintains course information |
| Instructors | Stores instructor details |
| Enrollments | Represents student course enrollment information |
| Departments | Maintains department-related information |

These entities represent the core components of a university management database and provide a foundation for practicing relational database operations.

## 🔗 Entity Relationship Diagram (ER Diagram)

The ER diagram highlights primary keys, foreign keys and relationships between tables.

![University Course Management System ER Diagram](01_ER_Diagram/University_Course_Management_ER_Diagram.png)

## 📸 Project Screenshots
The screenshots showcase practical implementation of different SQL operations and analytical techniques, including:

### 1. Database Schema
![Database Schema](02_Screenshots/Database_Schema.png)

### 2. Table Overview
![Table Overview](02_Screenshots/Table_Overview.png)

### 3. Joins & Filtering
![Joins & Filtering](02_Screenshots/Joins_Filtering.png)

### 4. Aggregate Analysis
![Aggregate Analysis](02_Screenshots/Aggregate_Analysis.png)

### 5. Multiple Table Analysis
![Multiple Table Analysis](02_Screenshots/Multiple_Table_Analysis.png)

### 6. Student-Course Analysis
![Student-Course Analysis](02_Screenshots/Student_Course_Analysis.png)

### 7. Left Join Analysis
![Left Join Analysis](02_Screenshots/Left_Join_Analysis.png)

### 8. Subquery Analysis
![Subquery Analysis](02_Screenshots/Subquery_Analysis.png)

### 9. Advanced SQL Analysis
![Advanced SQL Analysis](02_Screenshots/Advanced_SQL_Analysis.png)

### 10. Maximum Salary Analysis
![Maximum Salary Analysis](02_Screenshots/Maximum_Salary_Analysis.png)

### 11. Student Category Analysis
![Student Category Analysis](02_Screenshots/Student_Category_Analysis.png)

The database contains five tables:

| Table | Purpose |
|---|---|
| `Departments` | Department names that group courses and instructors |
| `Students` | Student details, birth dates, and university enrollment dates |
| `Instructors` | Instructor names, emails, salaries, and their departments |
| `Courses` | Course names, credit values, and the department offering each course |
| `Enrollments` | Links students to courses, with the date of each enrollment |

## 📚 SQL Concepts & Techniques Practiced

This project demonstrates practical applications of the following SQL concepts:

| SQL Concept | Techniques / Commands |
|---|---|
| Database Operations | CREATE DATABASE, CREATE TABLE |
| DDL | CREATE, ALTER, DROP |
| DML | INSERT, UPDATE, DELETE |
| Data Retrieval | SELECT, DISTINCT |
| Filtering & Sorting | WHERE, ORDER BY, LIMIT |
| Aggregate Functions | COUNT(), SUM(), AVG(), MIN(), MAX() |
| Grouping | GROUP BY, HAVING |
| Joins | INNER JOIN, LEFT JOIN |
| Subqueries | Nested queries |
| Date Functions | Date manipulation and extraction |
| String Functions | String manipulation and extraction |
| Conditional Logic | CASE WHEN |
| Window Functions | Running totals and analytical calculations |
| CRUD Operations | Create, Read, Update and Delete |

## 📊 Analytical Applications

The database structure and SQL techniques provide opportunities to answer university-related data questions, such as:

1. Retrieve student and course information.
2. Analyze student enrollment records.
3. Retrieve course-related information.
4. Analyze records using aggregate functions.
5. Group records and filter results using HAVING.
6. Retrieve related information from multiple tables using joins.
7. Use subqueries to solve data retrieval problems.
8. Apply date functions to analyze date-related records.
9. Perform string manipulation on stored information.
10. Calculate running totals and other analytical results using window functions.

*Note: These are examples of the types of questions supported by the database and SQL techniques. Refer to the SQL script for the exact assignment questions and their solutions.*

## 📂 Project Structure

```text
SQL-University-Course-Management-System/
│
├── README.md
├── University Course Management System_Assignment_1.sql
│
├── 01_ER_Diagram/
│   └── [University_Course_Management_ER_Diagram.png]
│
└── 02_Screenshots/
    ├── Database_Schema.png
    ├── Table_Overview.png
    ├── Joins_Filtering.png
    ├── Aggregate_Analysis.png
    ├── Multiple_Table_Analysis.png
    ├── Student_Course_Analysis.png
    ├── Left_Join_Analysis.png
    ├── Subquery_Analysis.png
    ├── Advanced_SQL_Analysis.png
    ├── Maximum_Salary_Analysis.png
    └── Student_Category_Analysis.png
```

## 🚀 How to Run This Project

Follow these steps to execute the project:

1. Clone the repository:

   bash
   git clone https://github.com/Adil917-DA/SQL-University-Course-Management-System.git
   

2. Open PostgreSQL using pgAdmin.

3. Create a new database for the University Course Management System.

4. Open the SQL script in the pgAdmin Query Tool.

5. Execute the SQL statements in the appropriate sequence.

6. Verify the database tables and inserted records.

7. Execute the analytical queries and review the output.

## 💡 Learning Outcomes

Through this project, I have developed practical understanding of:

- Relational database design and management.
- SQL database creation and manipulation.
- Data retrieval and filtering.
- Working with relationships between multiple tables.
- Applying aggregate functions and joins.
- Solving data problems using subqueries.
- Performing date and string manipulation.
- Applying window functions for analytical calculations.

## 🎓 Skills Demonstrated

- PostgreSQL
- SQL Query Writing
- Relational Database Management
- Database Design Fundamentals
- Data Manipulation and Retrieval
- Joins and Subqueries
- Aggregate Functions
- Window Functions
- Analytical Problem Solving

## 👨‍💻 Author

**Adil Ahamad**

Aspiring Data Analyst | PostgreSQL | SQL | Power BI | Excel | Python

GitHub: https://github.com/Adil917-DA

LinkedIn: https://www.linkedin.com/in/adil-ahamad-3a031480

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.
