USE OrgDB -- Using the Database created for Day - 2 assignment for referring the data
GO

-- 1.Create a scalar function to categorize employees based on salary.
CREATE FUNCTION dbo.FnGetStaffCategory (@Salary DECIMAL(10,2))
RETURNS NVARCHAR(20)
AS
BEGIN
    RETURN
        CASE
            WHEN @Salary < 50000 THEN 'Junior'
            WHEN @Salary BETWEEN 50000 AND 70000 THEN 'Mid-Level'
            ELSE 'Senior'
        END;
END;
GO

-- 2.Create an inline TVF to return all employees in a given department.
CREATE FUNCTION dbo.FnGetStaffByDept
(
    @DeptId INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        s.StaffId,
        s.FirstName + N' ' + s.LastName AS FullName,
        s.Salary,
        s.BranchId,
        s.DepartmentId
    FROM org.Staff AS s
    WHERE s.DepartmentId = @DeptId
);
GO


-- 3.Use the function in a SELECT statement to show employee category and salary.
SELECT
    d.StaffId,
    d.FullName,
    d.Salary,
    dbo.FnGetStaffCategory(d.Salary) AS Category
FROM dbo.FnGetStaffByDept(1) AS d
ORDER BY d.FullName;
GO 


CREATE FUNCTION dbo.AcceptFullName (@FullName NVARCHAR(400))
RETURNS @NameParts TABLE (
    FirstName NVARCHAR(100),
    MiddleName NVARCHAR(100),
    LastName NVARCHAR(100)
)
AS
BEGIN
    DECLARE @CommaPos INT;
    DECLARE @LastName NVARCHAR(100);
    DECLARE @RestOfName NVARCHAR(300);
    DECLARE @FirstSpacePos INT;
    DECLARE @LastSpacePos INT;
    DECLARE @FirstName NVARCHAR(100);
    DECLARE @MiddleNameValue NVARCHAR(100);

    -- 1. Find the Last Name (part before the comma)
    SET @CommaPos = CHARINDEX(',', @FullName);
    IF @CommaPos > 0
    BEGIN
        SET @LastName = LTRIM(RTRIM(LEFT(@FullName, @CommaPos - 1)));
        SET @RestOfName = LTRIM(RTRIM(SUBSTRING(@FullName, @CommaPos + 1, LEN(@FullName))));

        -- 2. Find the First Name and Middle Name from the rest of the string
        SET @FirstSpacePos = CHARINDEX(' ', @RestOfName);

        IF @FirstSpacePos = 0 -- Only FirstName present
        BEGIN
            SET @FirstName = @RestOfName;
            SET @MiddleNameValue = NULL;
        END
        ELSE -- FirstName and MiddleName(s) present
        BEGIN
            SET @FirstName = LTRIM(RTRIM(LEFT(@RestOfName, @FirstSpacePos - 1)));
            -- Everything after the first name and its space is considered the middle name(s)
            SET @MiddleNameValue = LTRIM(RTRIM(SUBSTRING(@RestOfName, @FirstSpacePos + 1, LEN(@RestOfName))));
        END
    END
    ELSE
    BEGIN
        -- Handle cases without a comma if necessary, but per prompt constraints we assume the format.
        -- For this specific request, we can assume the format is consistent.
        SET @LastName = NULL;
        SET @FirstName = NULL;
        SET @MiddleNameValue = NULL;
    END

    INSERT INTO @NameParts (FirstName, MiddleName, LastName)
    VALUES (@FirstName, @MiddleNameValue, @LastName);

    RETURN;
END;

DECLARE @PersonId INT = 1;
DECLARE @NewFirstName NVARCHAR(50) = 'Aqore';
DECLARE @SQLStatement NVARCHAR(MAX);

-- Construct the dynamic SQL statement using sp_executesql for safe parameter handling
SET @SQLStatement = 
    N'UPDATE p 
    SET p.FirstName = @FirstNameParam 
    FROM dbo.Person AS p 
    WHERE p.PersonId = @PersonIdParam;';

-- Use a TRY...CATCH block with transactions for error handling and control
BEGIN TRY
    BEGIN TRANSACTION;

    -- Execute the dynamic SQL statement with parameters
    EXEC sp_executesql 
        @stmt = @SQLStatement, 
        @params = N'@FirstNameParam NVARCHAR(50), @PersonIdParam INT',
        @FirstNameParam = @NewFirstName,
        @PersonIdParam = @PersonId;

    -- If no errors occurred, commit the transaction
    COMMIT TRANSACTION;
    PRINT 'Transaction committed successfully.';
END TRY
BEGIN CATCH
    -- If an error occurred, roll back the transaction
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    -- Optionally, print error information
    PRINT 'Transaction rolled back due to an error.';
    PRINT ERROR_MESSAGE();
END CATCH
