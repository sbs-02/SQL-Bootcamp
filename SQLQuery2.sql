CREATE DATABASE OrgDB;
GO

USE OrgDB;
GO

CREATE SCHEMA org;
GO

CREATE TABLE org.Branches (
    BranchId INT NOT NULL PRIMARY KEY,
    BranchName  NVARCHAR(100) NOT NULL,
    BranchCode NVARCHAR(10) NOT NULL UNIQUE,
    City NVARCHAR(50) NOT NULL,
    CreatedOn DATETIME DEFAULT GETDATE()
);  

CREATE TABLE org.Staff (
    StaffId INT NOT NULL PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Age INT CHECK (Age >= 18),
    Email NVARCHAR(100) NOT NULL UNIQUE,
    BranchId INT NOT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    HireDate DATE NOT NULL,
    FOREIGN KEY (BranchId) REFERENCES org.Branches(BranchId)
);

INSERT INTO org.Branches (BranchId, BranchName, BranchCode, City)
VALUES
 (1, 'AQORE Kathmandu','BR001','Kathmandu'),
 (2, 'AQORE Pokhara','BR002','Pokhara'),
 (3, 'AQORE Nepalgunj','BR003','Nepalgunj');

INSERT INTO org.Staff (StaffId, FirstName, LastName, Age, Email, BranchId, Salary, HireDate)
VALUES
 (1, 'Saksham', 'Dangol', 23, 'saksham.dangol@gmail.com', 1, 100000.00, '2026-01-01'),
 (2, 'John', 'Doe', 24, 'johndoe@gmail.com', 1, 80000.00, '2025-11-11'),
 (3, 'Dipak', 'Poudel', 22, 'dipak.poudel@gmail.com', 2, 50000.00, '2025-09-20'),
 (4, 'John', 'Lenon', 25, 'john.lenon@gmail.com', 3, 50000.00, '2025-08-05'),
 (5, 'Tommy', 'Walker', 26, 'tommy.walker@gmail.com', 2, 50000.00, '2025-06-01');

SELECT * 
FROM org.Branches;

SELECT * 
FROM org.Staff;

UPDATE org.Staff
SET Age = 26
WHERE StaffId = 1;

SELECT * 
FROM org.Staff;

UPDATE org.Staff
SET Age = 41
WHERE StaffId = 5;

SELECT * 
FROM org.Staff;











