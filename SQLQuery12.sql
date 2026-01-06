USE OrgDB
GO

-- 1.Raise an error if employee salary < 20,000.
CREATE PROCEDURE SpAddStaff_MinSalary
    @StaffId INT,
    @FirstName NVARCHAR(50),
    @LastName NVARCHAR(50),
    @Age INT,
    @Email NVARCHAR(100),
    @BranchId INT,
    @Salary DECIMAL(10,2),
    @HireDate DATE,
    @DepartmentId INT
AS
BEGIN
    IF @Salary < 20000
    BEGIN
        RAISERROR ('Salary must be at least 20,000', 16, 1);
        RETURN;
    END

    INSERT INTO org.Staff
    (
        StaffId, FirstName, LastName, Age,
        Email, BranchId, Salary, HireDate, DepartmentId
    )
    VALUES
    (
        @StaffId, @FirstName, @LastName, @Age,
        @Email, @BranchId, @Salary, @HireDate, @DepartmentId
    );
END;
GO

EXEC SpAddStaff_MinSalary
    40, 'Ramesh', 'Adhikari', 25,
    'rameshadhikari@gmail.com', 1, 17000,
    '2025-02-01', 1;
GO

-- 2.Use THROW inside TRY…CATCH to handle invalid department insert.
CREATE PROCEDURE SpAddStaff_TryCatch
    @StaffId INT,
    @FirstName NVARCHAR(50),
    @LastName NVARCHAR(50),
    @Age INT,
    @Email NVARCHAR(100),
    @BranchId INT,
    @Salary DECIMAL(10,2),
    @HireDate DATE,
    @DepartmentId INT
AS
BEGIN
    BEGIN TRY
        INSERT INTO org.Staff
        (
            StaffId, FirstName, LastName, Age,
            Email, BranchId, Salary, HireDate, DepartmentId
        )
        VALUES
        (
            @StaffId, @FirstName, @LastName, @Age,
            @Email, @BranchId, @Salary, @HireDate, @DepartmentId
        );
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

EXEC SpAddStaff_TryCatch
    41, 'Ramesh', 'Koirala', 27,
    'rameshkoirala@gmail.com', 2, 55000,
    '2025-03-01', 20;
GO

-- 3.Demonstrate a simple loop using GOTO to print numbers 1–10.
DECLARE @Counter INT = 0;

StartLoop:

SET @Counter = @Counter + 1;

PRINT @Counter;

IF @Counter < 10

    GOTO StartLoop;

