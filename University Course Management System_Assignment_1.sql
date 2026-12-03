/* =====================================================================
   University Course Management System (PostgreSQL)
   Author : Adil Ahamad
   Purpose: Schema design, sample data, CRUD operations and 15 analytical
            queries (joins, aggregates, subqueries, window functions).

   How to run: execute top to bottom in pgAdmin / psql on an empty database.
   The script is re-runnable (it drops the tables first).
   ===================================================================== */


/* =====================================================================
   PART 1: SCHEMA
   ===================================================================== */


-- Departments
CREATE TABLE Departments (
    DepartmentID    INT PRIMARY KEY,
    DepartmentName  VARCHAR(80) NOT NULL
);

-- Students
CREATE TABLE Students (
    StudentID       INT PRIMARY KEY,
    FirstName       VARCHAR(50) NOT NULL,
    LastName        VARCHAR(50) NOT NULL,
    Email           VARCHAR(80) UNIQUE,
    BirthDate       DATE,
    EnrollmentDate  DATE
);

-- Instructors
CREATE TABLE Instructors (
    InstructorID    INT PRIMARY KEY,
    FirstName       VARCHAR(50) NOT NULL,
    LastName        VARCHAR(50) NOT NULL,
    Email           VARCHAR(80) UNIQUE,
    DepartmentID    INT NOT NULL,
    Salary          DECIMAL(10,2) CHECK (Salary >= 0),
    CONSTRAINT fk_instructors_department
        FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- Courses
CREATE TABLE Courses (
    CourseID        INT PRIMARY KEY,
    CourseName      VARCHAR(80) NOT NULL,
    DepartmentID    INT NOT NULL,
    Credits         INT CHECK (Credits > 0),
    CONSTRAINT fk_courses_department
        FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- Enrollments (a student can enrol in a given course only once)
CREATE TABLE Enrollments (
    EnrollmentID    INT PRIMARY KEY,
    StudentID       INT NOT NULL,
    CourseID        INT NOT NULL,
    EnrollmentDate  DATE,
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (CourseID)  REFERENCES Courses(CourseID),
    CONSTRAINT uq_student_course UNIQUE (StudentID, CourseID)
);


/* =====================================================================
   PART 2: SAMPLE DATA
   Note: extra rows are added on top of the basic sample data so that
   every query below returns a meaningful result.
   ===================================================================== */

INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES
    (1, 'Computer Science'),
    (2, 'Mathematics');

INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
    (1,  'John',     'Doe',     'john.doe@email.com',       '2000-01-15', '2022-08-01'),
    (2,  'Jane',     'Smith',   'jane.smith@email.com',     '1999-05-25', '2021-08-01'),
    (3,  'Atharava', 'Sharma',  'atharava.sharma@email.com','2002-03-12', '2023-08-01'),
    (4,  'Supriya',  'Singh',   'supriya.singh@email.com',  '2001-07-21', '2023-08-01'),
    (5,  'Rahul',    'Verma',   'rahul.verma@email.com',    '2002-11-05', '2024-01-15'),
    (6,  'Rama',     'Gupta',   'rama.gupta@email.com',     '2001-02-17', '2024-08-01'),
    (7,  'Amit',     'Kumar',   'amit.kumar@email.com',     '2003-06-25', '2025-01-10'),
    (8,  'Sonam',    'Yadav',   'sonam.yadav@email.com',    '2002-09-14', '2025-08-01'),
    (9,  'Arjun',    'Mishra',  'arjun.mishra@email.com',   '2001-12-30', '2023-07-15'),
    (10, 'Smriti',   'Rao',     'smriti.rao@email.com',     '2003-04-08', '2024-01-15'),
    (11, 'Karan',    'Malik',   'karan.malik@email.com',    '2002-10-19', '2025-01-10'),
    (12, 'Tuba',     'Khan',    'tuba.khan@email.com',      '2001-08-11', '2023-08-01'),
    (13, 'Mohan',    'Das',     'mohan.das@email.com',      '2002-05-27', '2024-08-01'),
    (14, 'Suparna',  'Roy',     'suparna.roy@email.com',    '2003-01-03', '2025-08-01'),
    -- Student with no enrollment (used to demonstrate the LEFT JOIN in Q11)
    (15, 'Neha',     'Joshi',   'neha.joshi@email.com',     '2003-09-09', '2025-08-01');

INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits)
VALUES
    (101, 'Introduction to SQL',   1, 3),
    (102, 'Data Structures',       1, 4),
    (103, 'Discrete Mathematics',  2, 3),
    (104, 'Database Systems',      1, 4),
    (105, 'Statistics',            2, 3);

INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID, Salary)
VALUES
    (1, 'Alice',  'Johnson',  'alice.johnson@univ.com',  1, 68000.00),
    (2, 'Bob',    'Lee',      'bob.lee@univ.com',        2, 61000.00),
    (3, 'Jimmy',  'Clarke',   'jimmy.clarke@univ.com',   1, 73000.00),
    (4, 'Michel', 'Dawson',   'michel.dawson@univ.com',  2, 58000.00),
    (5, 'Jimmy',  'Anderson', 'jimmy.anderson@univ.com', 2, 53000.00);

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
    (1,  1,  101, '2022-08-01'),
    (2,  2,  102, '2021-08-01'),
    (3,  3,  101, '2023-08-01'),
    (4,  3,  102, '2023-08-02'),
    (5,  4,  101, '2023-08-01'),
    (6,  4,  102, '2023-08-02'),
    (7,  5,  101, '2024-01-15'),
    (8,  5,  102, '2024-01-16'),
    (9,  6,  101, '2024-08-01'),
    (10, 6,  102, '2024-08-02'),
    (11, 7,  101, '2025-01-10'),
    (12, 7,  102, '2025-01-11'),
    (13, 8,  101, '2025-08-01'),
    (14, 8,  102, '2025-08-02'),
    (15, 9,  101, '2023-07-15'),
    (16, 10, 101, '2024-01-15'),
    (17, 11, 101, '2025-01-10'),
    (18, 12, 101, '2023-08-01'),
    (19, 13, 101, '2024-08-01'),
    (20, 14, 101, '2025-08-01'),
    -- enrolments in the Mathematics / Database Systems courses
    (21, 9,  103, '2023-08-01'),
    (22, 10, 104, '2024-02-01'),
    (23, 11, 105, '2025-02-01'),
    (24, 12, 104, '2023-08-15'),
    (25, 13, 103, '2024-09-01'),
    (26, 14, 105, '2025-09-01');


/* =====================================================================
   PART 3: CRUD OPERATIONS ON ALL TABLES
   (Uses IDs in the 99/199 range so they never clash with the sample data.)
   ===================================================================== */

-- ---------- 1. Departments ----------
-- C
INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES (99, 'Biology');
-- R
SELECT * FROM Departments;
-- U
UPDATE Departments
SET DepartmentName = 'Chemistry'
WHERE DepartmentID = 99;
-- D
DELETE FROM Departments
WHERE DepartmentID = 99;

-- ---------- 2. Students ----------
-- C
INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES (99, 'Vijay', 'Verma', 'verma.vijay@email.com', '2003-08-16', '2022-09-03');
-- R
SELECT * FROM Students;
-- U
UPDATE Students
SET Email = 'vijay.verma@email.com'
WHERE StudentID = 99;
-- D
DELETE FROM Students
WHERE StudentID = 99;

-- ---------- 3. Instructors ----------
-- C
INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID, Salary)
VALUES (99, 'Richard', 'Clarke', 'richard.clarke@univ.com', 2, 64000.00);
-- R
SELECT * FROM Instructors;
-- U
UPDATE Instructors
SET Salary = 70000.00
WHERE InstructorID = 99;
-- D
DELETE FROM Instructors
WHERE InstructorID = 99;

-- ---------- 4. Courses ----------
-- C
INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits)
VALUES (199, 'Java Programming', 1, 4);
-- R
SELECT * FROM Courses;
-- U
UPDATE Courses
SET Credits = 5
WHERE CourseID = 199;
-- D
DELETE FROM Courses
WHERE CourseID = 199;

-- ---------- 5. Enrollments ----------
-- C
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES (99, 1, 102, '2022-09-01');
-- R
SELECT * FROM Enrollments;
-- U
UPDATE Enrollments
SET EnrollmentDate = '2022-09-15'
WHERE EnrollmentID = 99;
-- D
DELETE FROM Enrollments
WHERE EnrollmentID = 99;


/* =====================================================================
   PART 4: QUERIES
   ===================================================================== */

-- Q2. Retrieve students who enrolled after 2022.
SELECT StudentID, FirstName, LastName, EnrollmentDate
FROM Students
WHERE EnrollmentDate >= '2023-01-01'
ORDER BY EnrollmentDate, StudentID;


-- Q3. Retrieve courses offered by the Mathematics department (limit 5).
SELECT d.DepartmentName, c.CourseName
FROM Courses c
JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
ORDER BY c.CourseName
LIMIT 5;


-- Q4. Number of students per course, only courses with more than 5 students.
SELECT c.CourseName,
       COUNT(DISTINCT e.StudentID) AS No_of_Students
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseName
HAVING COUNT(DISTINCT e.StudentID) > 5
ORDER BY No_of_Students DESC;


-- Q5. Students enrolled in BOTH 'Introduction to SQL' AND 'Data Structures'.
SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c     ON e.CourseID  = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2
ORDER BY s.StudentID;


-- Q6. Students enrolled in EITHER 'Introduction to SQL' OR 'Data Structures'.
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c     ON e.CourseID  = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
ORDER BY s.StudentID;


-- Q7. Average number of credits across all courses.
SELECT ROUND(AVG(Credits), 2) AS Avg_Credits
FROM Courses;


-- Q8. Maximum instructor salary in the Computer Science department.
SELECT MAX(i.Salary) AS Max_Salary
FROM Instructors i
JOIN Departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';


-- Q9. Number of students enrolled in each department.
--     (LEFT JOINs keep departments that have no enrolments.)
SELECT d.DepartmentID,
       d.DepartmentName,
       COUNT(DISTINCT e.StudentID) AS Total_Students
FROM Departments d
LEFT JOIN Courses c     ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e ON c.CourseID     = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName
ORDER BY d.DepartmentID;


-- Q10. INNER JOIN: students and their corresponding courses.
SELECT s.FirstName, s.LastName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c     ON e.CourseID  = c.CourseID
ORDER BY s.FirstName, s.LastName, c.CourseName;


-- Q11. LEFT JOIN: all students and their courses, if any
--      (Neha Joshi appears with a NULL course).
SELECT s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c     ON e.CourseID  = c.CourseID
ORDER BY s.FirstName, s.LastName, c.CourseName;


-- Q12. Subquery: students enrolled in courses that have more than 10 students.
SELECT DISTINCT s.FirstName, s.LastName
FROM Students s
WHERE s.StudentID IN (
        SELECT e.StudentID
        FROM Enrollments e
        WHERE e.CourseID IN (
                SELECT CourseID
                FROM Enrollments
                GROUP BY CourseID
                HAVING COUNT(DISTINCT StudentID) > 10
        )
)
ORDER BY s.FirstName, s.LastName;


-- Q13. Extract the year from each student's EnrollmentDate.
SELECT StudentID, FirstName, LastName,
       EXTRACT(YEAR FROM EnrollmentDate) AS Enrollment_Year
FROM Students
ORDER BY Enrollment_Year, StudentID;


-- Q14. Concatenate the instructor's first and last name.
SELECT InstructorID,
       CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors
ORDER BY InstructorID;


-- Q15. Running total of enrolments (overall, and within each course).
SELECT EnrollmentID,
       StudentID,
       CourseID,
       COUNT(*) OVER (ORDER BY EnrollmentID)                       AS Running_Total,
       COUNT(*) OVER (PARTITION BY CourseID ORDER BY EnrollmentID) AS Running_Total_By_Course
FROM Enrollments
ORDER BY EnrollmentID;


-- Q16. Label students 'Senior' (enrolled more than 4 years ago) or 'Junior'.
SELECT StudentID,
       FirstName,
       LastName,
       EnrollmentDate,
       CASE
           WHEN EnrollmentDate < CURRENT_DATE - INTERVAL '4 years' THEN 'Senior'
           ELSE 'Junior'
       END AS StudentLevel
FROM Students
ORDER BY EnrollmentDate;
