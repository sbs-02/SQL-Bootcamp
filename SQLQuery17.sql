USE OrgDB;
GO

DECLARE @Sql NVARCHAR(MAX);
-- 1.Write a dynamic SQL query to select employees with a salary above a user-defined threshold.
SET @Sql = N'SELECT * FROM org.Staff WHERE Salary > 50000';

EXEC(@Sql);


-- 2.Create a dynamic report by selecting columns based on input parameters.
DECLARE @MinSalary DECIMAL(10,2) = 60000;

SET @Sql = N'SELECT * FROM org.Staff WHERE Salary > @Salary';

EXEC sp_executesql
@Sql,
N'@Salary DECIMAL(10,2)',
@Salary = @MinSalary;

-- 3.Implement sp_executesql with multiple parameters for department and salary filtering.
DECLARE @ColName NVARCHAR(50) = 'Salary';

SET @Sql = N'
SELECT FirstName + '' '' + LastName AS FullName, ' + @ColName + '
FROM org.Staff
';

EXEC(@Sql);