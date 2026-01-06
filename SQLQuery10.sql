USE OrgDB -- Using the Database created for Day - 2 assignment for referring the data
GO

-- 1.Create a temp table to store employees earning more than 50,000.
CREATE TABLE #HighEarners (
    StaffId INT,
    FullName NVARCHAR(200),
    Salary DECIMAL(10,2),
    DepartmentId INT,
);
GO

INSERT INTO #HighEarners (StaffId, FullName, Salary, DepartmentId)
SELECT
    s.StaffId,
    s.FirstName + N' ' + s.LastName AS FullName,
    s.Salary,
    s.DepartmentId
FROM org.Staff AS s
WHERE s.Salary > 50000;
GO

SELECT * FROM #HighEarners ORDER BY Salary DESC;
GO

-- 2.Create a table variable to store employees under 30 years old.
DECLARE @YoungStaff TABLE (
    StaffId INT PRIMARY KEY,
    FullName NVARCHAR(200),
    Age INT,
    Email NVARCHAR(100),
    DepartmentId INT
);

INSERT INTO @YoungStaff (StaffId, FullName, Age, Email, DepartmentId)
SELECT
    s.StaffId,
    s.FirstName + N' ' + s.LastName AS FullName,
    s.Age,
    s.Email,
    s.DepartmentId
FROM org.Staff AS s
WHERE s.Age < 30;

SELECT * FROM @YoungStaff;
GO

-- 3.Write a stored procedure that uses a temp table to produce a report of employees with their category (Junior/Mid/Senior).
CREATE PROCEDURE Sp_StaffCategoryReport
AS
BEGIN

    CREATE TABLE #EmpReport (
        StaffId INT,
        FullName NVARCHAR(200),
        Salary DECIMAL(10,2),
        DepartmentId INT
    );

    INSERT INTO #EmpReport (StaffId, FullName, Salary, DepartmentId)
    SELECT
        s.StaffId,
        s.FirstName + N' ' + s.LastName AS FullName,
        s.Salary,
        s.DepartmentId
    FROM org.Staff AS s;

    -- Final report with category
    SELECT
        r.StaffId,
        r.FullName,
        r.Salary,
        dbo.FnGetStaffCategory(r.Salary) AS Category,
        r.DepartmentId
    FROM #EmpReport AS r
    ORDER BY Category, Salary DESC;

END;
GO

EXEC Sp_StaffCategoryReport;
GO