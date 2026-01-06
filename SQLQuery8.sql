USE OrgDB -- Using the Database created for Day - 2 assignment for referring the data
GO

-- 1.Create an SP to insert a new employee.
CREATE PROCEDURE SpAddStaff
    @StaffId INT,
    @FirstName NVARCHAR(50),
    @LastName NVARCHAR(50),
    @Age INT,
    @Email NVARCHAR(100),
    @BranchId INT,
    @Salary DECIMAL(10,2),
    @HireDate DATE,
    @DepartmentId INT = NULL   
AS
BEGIN
    -- Insert the new staff row 
    INSERT INTO org.Staff (
        StaffId, FirstName, LastName, Age, Email, BranchId, Salary, HireDate, DepartmentId
    )
    VALUES (
        @StaffId, @FirstName, @LastName, @Age, @Email, @BranchId, @Salary, @HireDate, @DepartmentId
    );
END;
GO

EXEC SpAddStaff
    @StaffId = 11,
    @FirstName = N'Kabir',
    @LastName  = N'Sharma',
    @Age       = 29,
    @Email     = N'kabir.sharma@example.com',
    @BranchId  = 1,
    @Salary    = 65000.00,
    @HireDate  = '2025-12-01',
    @DepartmentId = 1;
GO

-- 2.Create an SP to retrieve the salary of an employee using an output parameter.
CREATE PROCEDURE SpGetStaffSalary
    @StaffId INT,
    @Salary DECIMAL(10,2) OUTPUT
AS
BEGIN
    -- To get salary
    SELECT @Salary = Salary
    FROM org.Staff
    WHERE StaffId = @StaffId;
END;
GO

DECLARE @Sal DECIMAL(10,2);

EXEC SpGetStaffSalary
    @StaffId = 2,
    @Salary = @Sal OUTPUT;

SELECT @Sal AS StaffSalary;
GO

-- 3.Modify the insert SP to include a basic validation: salary must be >0.
CREATE PROCEDURE SpAddStaff_Validated
    @StaffId INT,
    @FirstName NVARCHAR(50),
    @LastName NVARCHAR(50),
    @Age INT,
    @Email NVARCHAR(100),
    @BranchId INT,
    @Salary DECIMAL(10,2),
    @HireDate DATE,
    @DepartmentId INT = NULL
AS
BEGIN
    -- Validate salary > 0
    IF @Salary < 0
    BEGIN
        ;THROW 50010, 'Validation failed: Salary must be greater than 0.', 1;
    END

    -- Insert only after validations pass
    INSERT INTO org.Staff (
        StaffId, FirstName, LastName, Age, Email, BranchId, Salary, HireDate, DepartmentId
    )
    VALUES (
        @StaffId, @FirstName, @LastName, @Age, @Email, @BranchId, @Salary, @HireDate, @DepartmentId
    );
END;
GO

-- Valid insert 
EXEC SpAddStaff_Validated
    @StaffId = 12,
    @FirstName = N'Ishan',
    @LastName  = N'Pradhan',
    @Age       = 23,
    @Email     = N'ishanpradhan@gmail.com',
    @BranchId  = 2,
    @Salary    = 60000.00,
    @HireDate  = '2025-06-12',
    @DepartmentId = 1;
GO

-- Invalid insert (salary < 0) -> will THROW
EXEC SpAddStaff_Validated
    @StaffId = 13,
    @FirstName = N'Ram',
    @LastName  = N'Bahadur Rana',
    @Age       = 25,
    @Email     = N'rambahadur@gmail.com',
    @BranchId  = 1,
    @Salary    = 0.00,          
    @HireDate  = '2025-12-10',
    @DepartmentId = 1; 
GO