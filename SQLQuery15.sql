USE OrgDB;
GO

-- 1.Use CROSS APPLY to calculate annual salary for all employees.
SELECT
    s.StaffId,
    s.FirstName + ' ' + s.LastName AS FullName,
    s.Salary,
    v.AnnualSalary
FROM org.Staff s
CROSS APPLY
(
    SELECT s.Salary * 12 AS AnnualSalary
) v;
GO

-- 2.Implement a CASE statement to categorize employees by salary.
SELECT
    StaffId,
    FirstName + ' ' + LastName AS FullName,
    Salary,
    CASE
        WHEN Salary < 50000 THEN 'Junior'
        WHEN Salary BETWEEN 50000 AND 70000 THEN 'Mid-Level'
        ELSE 'Senior'
    END AS SalaryCategory
FROM org.Staff;
GO

--3.Write a WHILE loop to print numbers from 1 to 10.
DECLARE @Counter INT = 1;

WHILE @Counter <= 10

BEGIN

    PRINT @Counter

    SET @Counter = @Counter + 1;

END;
GO