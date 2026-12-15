SELECT s.Student_Name, d.Dept_Name FROM STUDENTDETAILS s
INNER JOIN DEPARTMENT d ON s.Dept_ID = d.Dept_ID;

SELECT d.Dept_ID, d.Dept_Name, d.Location, s.Student_Name FROM DEPARTMENT d
LEFT JOIN STUDENTDETAILS s ON d.Dept_ID = s.Dept_ID;

SELECT s.Student_Name, c.Course_Name, e.Enrollment_Date FROM ENROLLMENT e
INNER JOIN STUDENTDETAILS s ON e.Student_ID = s.Student_ID
INNER JOIN COURSE c ON e.Course_ID = c.Course_ID;

SELECT DISTINCT s.Student_ID, s.Student_Name, e.Marks FROM STUDENTDETAILS s
INNER JOIN ENROLLMENT e ON s.Student_ID = e.Student_ID
WHERE e.Marks > 80;

SELECT * FROM STUDENTDETAILS
WHERE Fees > (
    SELECT AVG(Fees)
    FROM STUDENTDETAILS
);

SELECT d.Dept_ID, d.Dept_Name, COUNT(s.Student_ID) AS Total_Students FROM DEPARTMENT d
INNER JOIN STUDENTDETAILS s ON d.Dept_ID = s.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name
HAVING COUNT(s.Student_ID) = (
    SELECT MAX(COUNT(*))
    FROM STUDENTDETAILS
    GROUP BY Dept_ID
);

SELECT DISTINCT s.Student_ID, s.Student_Name FROM STUDENTDETAILS s
INNER JOIN ENROLLMENT e ON s.Student_ID = e.Student_ID
WHERE e.Course_ID IN (
    SELECT Course_ID
    FROM ENROLLMENT
    WHERE Student_ID = 101
)
AND s.Student_ID <> 101;

SELECT * FROM COURSE WHERE Course_Fee > (
    SELECT AVG(Course_Fee)
    FROM COURSE
);