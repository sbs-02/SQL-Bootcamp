USE OrgDB
GO

-- 1.Insert a record with a specific identity value.
-- Creating a new Table with an Identity Column.
CREATE TABLE org.StaffIdentity
(
    StaffId INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Age INT,
    Email NVARCHAR(100),
    BranchId INT,
    Salary DECIMAL(10,2),
    HireDate DATE,
    DepartmentId INT
);
GO

-- Creating a stored procedure.
CREATE PROCEDURE SpInsertStaff_WithIdentity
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
    SET IDENTITY_INSERT org.StaffIdentity ON;

    INSERT INTO org.StaffIdentity
            (
        StaffId, FirstName, LastName, Age,
        Email, BranchId, Salary, HireDate, DepartmentId
    )

    VALUES
        (
        @StaffId, @FirstName, @LastName, @Age,
        @Email, @BranchId, @Salary, @HireDate, @DepartmentId
    );

    SET IDENTITY_INSERT org.StaffIdentity OFF;
END;
GO

EXEC SpInsertStaff_WithIdentity
    1,
    'Hari',
    'Bhandari',
    32,
    'hari.bhandari@gmail.com',
    1,
    65000,
    '2025-04-01',
    1;

EXEC SpInsertStaff_WithIdentity
    2,
    'Sita',
    'Gurung',
    28,
    'sita.gurung@gmail.com',
    2,
    58000,
    '2025-04-05',
    1;

EXEC SpInsertStaff_WithIdentity
    3,
    'Ramesh',
    'Adhikari',
    35,
    'ramesh.adhikari@gmail.com',
    1,
    72000,
    '2025-04-07',
    1;

EXEC SpInsertStaff_WithIdentity
    4,
    'Nirmala',
    'Shrestha',
    30,
    'nirmala.shrestha@gmail.com',
    3,
    60000,
    '2025-04-10',
    1;

EXEC SpInsertStaff_WithIdentity
    5,
    'Bikash',
    'Koirala',
    29,
    'bikash.koirala@gmail.com',
    2,
    55000,
    '2025-04-12',
    1;

SELECT * FROM org.StaffIdentity;

-- 2.Reseed identity after deleting the last few employees.
DBCC CHECKIDENT ('org.StaffIdentity');

DBCC CHECKIDENT ('org.StaffIdentity', RESEED, 5);

INSERT INTO org.StaffIdentity
(
    FirstName, LastName, Age, Email,
    BranchId, Salary, HireDate, DepartmentId
)
VALUES
(
    'Kiran', 'Thapa', 27,
    'kiran.thapa@gmail.com',
    2, 52000, '2025-04-15', 1
);

SELECT * FROM org.StaffIdentity;