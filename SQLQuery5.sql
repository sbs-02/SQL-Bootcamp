USE OrgDB -- Using the Database created for Day - 2 assignment for referring the data
GO

-- Create a TABLE Department with Id and Name for this assignment.
CREATE TABLE org.Department (
    DepartmentId INT NOT NULL PRIMARY KEY,
    DepartmentName NVARCHAR(50) NOT NULL UNIQUE
);
GO

INSERT INTO org.Department (DepartmentId, DepartmentName)
VALUES
    (1, 'IT'),
    (2, 'Admin'),
    (3, 'HR'),
    (4, 'Finance');
GO

-- Add DepartmentId to Staff TABLE.
ALTER TABLE org.Staff
ADD DepartmentId INT;
GO

ALTER TABLE org.Staff
ADD CONSTRAINT FK_Staff_Department FOREIGN KEY (DepartmentId) REFERENCES org.Department(DepartmentId);
GO

-- Assign staffs to a department.
UPDATE org.Staff
SET DepartmentId = 1 WHERE StaffId IN (1,2); 
UPDATE org.Staff
SET DepartmentId = 2 WHERE StaffId = 3;       
UPDATE org.Staff
SET DepartmentId = 3 WHERE StaffId = 4;       
UPDATE org.Staff
SET DepartmentId = 4 WHERE StaffId = 5;       
GO


-- Adding a few more staffs.
INSERT INTO org.Staff (StaffId, FirstName, LastName, Age, Email, BranchId, Salary, HireDate, DepartmentId)
VALUES
    (6, 'Sita', 'Shrestha', 28, 'sita.shrestha@gmail.com', 1, 60000.00, '2025-10-10', 1),
    (7, 'Ram', 'Koirala', 30, 'ram.koirala@gmail.com', 2, 55000.00, '2025-07-15', 2),
    (8, 'Anita', 'Magar', 27, 'anita.magar@gmail.com', 3, 58000.00, '2025-08-20', 3),
    (9, 'Binod', 'Thapa', 35, 'binod.thapa@gmail.com', 1, 70000.00, '2025-05-05', 4),
    (10, 'Prerana', 'Rana', 26, 'prerana.rana@gmail.com', 2, 62000.00, '2025-06-12', 1);
GO

-- Verifying the new added table, columns and JOIN.
SELECT s.StaffId, s.FirstName, s.LastName, s.Age, s.Email, b.BranchName, d.DepartmentName, s.Salary
FROM org.Staff s
JOIN org.Branches b ON s.BranchId = b.BranchId
JOIN org.Department d ON s.DepartmentId = d.DepartmentId;

-- 1.Show all staff earning more than the average salary in the company.

SELECT 
    s.FirstName + ' ' + s.LastName AS FullName,
    s.Salary,
    d.DepartmentName,
    b.BranchName
FROM org.Staff s
JOIN org.Departments d ON s.DepartmentId = d.DepartmentId
JOIN org.Branches b ON s.BranchId = b.BranchId
WHERE s.Salary > (SELECT AVG(Salary) FROM org.Staff);

-- 2.Use a CTE to get all staff in a specific department.

WITH ITStaff AS (
    SELECT 
        StaffId,
        FirstName + ' ' + LastName AS FullName,
        Age,
        Salary,
        BranchId,
        DepartmentId
    FROM org.Staff
    WHERE DepartmentId = 1 -- IT
)
SELECT 
    s.FullName,
    s.Age,
    s.Salary,
    b.BranchName,
    d.DepartmentName
FROM ITStaff s
JOIN org.Branches b ON s.BranchId = b.BranchId
JOIN org.Departments d ON s.DepartmentId = d.DepartmentId;

--3.Use ROW_NUMBER() to rank employees by Salary within each department.

SELECT 
    s.StaffId,
    s.FirstName + ' ' + s.LastName AS FullName,
    s.DepartmentId,
    d.DepartmentName,
    s.Salary,
    ROW_NUMBER() OVER(PARTITION BY s.DepartmentId ORDER BY s.Salary DESC) AS RowNum,
    RANK() OVER(PARTITION BY s.DepartmentId ORDER BY s.Salary DESC) AS RankNum
FROM org.Staff s
JOIN org.Departments d ON s.DepartmentId = d.DepartmentId
ORDER BY DepartmentId, RowNum;









