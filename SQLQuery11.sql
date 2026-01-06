-- Creating a new database
CREATE DATABASE OrgDB_Transactions
GO

USE OrgDB_Transactions;
GO

-- Creating schema to keep objects organized (org.Staff, org.Branches)
CREATE SCHEMA org;
GO

-- Creating required Tables
CREATE TABLE org.Staff ( 
	StaffId INT PRIMARY KEY,
	FullName NVARCHAR(100) NOT NULL,
	Age INT NOT NULL,
	DepartmentId INT NOT NULL
)
GO

-- 1.Insert multiple employees in a transaction and commit.
BEGIN TRANSACTION;

INSERT INTO org.Staff (StaffId, FullName, Age, DepartmentId)
VALUES(1, 'Saksham Dangol', 23, 1);

INSERT INTO org.Staff (StaffId, FullName, Age, DepartmentId)
VALUES (2, 'Anita Magar', 27, 2);

INSERT INTO org.Staff (StaffId, FullName, Age, DepartmentId)
VALUES (3, 'Ram Koirala', 30, 1);

INSERT INTO org.Staff (StaffId, FullName, Age, DepartmentId)
VALUES (6, 'Kiran Shrestha', 24, 1);

INSERT INTO org.Staff (StaffId, FullName, Age, DepartmentId)
VALUES (8, 'Raju BK', 17, 1);

INSERT INTO org.Staff (StaffId, FullName, Age, DepartmentId)
VALUES (9, 'Sita Lama', 16, 2);

COMMIT;

SELECT * FROM org.Staff
GO

-- 2.Write a transaction that rolls back if any employee is under 18.
BEGIN TRANSACTION;

INSERT INTO org.Staff
(
    StaffId,
    FullName,
    Age,
    DepartmentId
)
VALUES
(
    10,
    'Kishor Singh',
    16,
    1
);

IF (
    SELECT Age
    FROM org.Staff
    WHERE   FullName = 'Kishor Singh'
) < 18
    ROLLBACK;
ELSE
    COMMIT;

SELECT * FROM org.Staff WHERE StaffId = 10; -- No rows returned means Rollback succeeded
GO
