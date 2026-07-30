use universitydb;
Create Table DEPARTMENTS (
DEPID INT PRIMARY KEY,
DEPTNAME VARCHAR(100) NOT NULL);

CREATE TABLE Students  (
StudentID INT AUTO_INCREMENT PRIMARY KEY,
name  VARCHAR(50) NOT NULL,
DOB DATE,
DepartmentID INT References Departments(DEPID)
);

CREATE TABLE Courses   (
CourseID INT AUTO_INCREMENT PRIMARY KEY,
CourseName  VARCHAR(50) NOT NULL,
StudentID INT References Students(StudentID)
);
ALTER TABLE courses
MODIFY COLUMN CourseID INT NOT NULL;
ALTER TABLE courses
DROP PRIMARY KEY;
select * from students;

-- a
select name,studentID,DOB, departmentID, deptname from students, departments where students.departmentID=departments.DEPID;

-- b
select name, students.studentID, coursename from students, courses where students.studentID=courses.studentID and courses.CourseName='AI';

-- c
SELECT DepartmentID,
       COUNT(*) AS StudentCount
FROM students
GROUP BY DepartmentID;

-- d
select students.StudentID, name, CourseName from students, courses where students.StudentID=courses.StudentID and name='shivani';

-- e
select students.StudentID, name, COUNT(CourseID) AS TotalCourses from students, courses where students.studentID=courses.studentID group by courses.studentID Having count(courses.CourseID) >1;

-- f
SELECT DepartmentID,
    AVG(TIMESTAMPDIFF(YEAR, DOB, CURDATE())) AS Age
FROM students group by DepartmentID;

-- g
select DepartmentID, maxStudent from (
SELECT DepartmentID,
    (count(DepartmentID)) AS maxStudent
FROM students group by DepartmentID) as dept_count where maxStudent=(select max(maxStudent) from (SELECT COUNT(*) AS maxStudent
        FROM students
        GROUP BY DepartmentID
    ) AS temp);
    
-- h
select students.studentid, name, CourseID from students left join courses on students.studentID=courses.studentID where courseID is null;
select students.studentid, name, CourseID from students left join courses on students.studentID=courses.studentID;

-- i
select students.studentid, name, count(courseID) as total_courses from students left join courses on students.studentID=courses.studentID group by studentid;

-- j (here i have taken engineering instead of computer sciense and 'D' instead of 'Data')
create temporary table temp as 
select students.studentid, name, DEPTNAME from students left join departments on students.DepartmentID=departments.DEPID;

select temp.studentid, name, DEPTNAME, CourseName  from temp, courses where temp.studentID=courses.studentID and CourseName like '%D%';

