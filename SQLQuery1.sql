CREATE DATABASE TrainingDB;
GO

USE TrainingDB;
GO
 
CREATE TABLE Employees (
    EmployeeId INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Salary DECIMAL(10,2)
);
GO
 
INSERT INTO Employees (FirstName, LastName, Salary) VALUES
('Saskham', 'Bir Singh', 100000.00),
('John', 'Doe', 80000.00),
('Ram', 'Bahadur', 60000.00);
GO

SELECT * FROM Employees;

SELECT FirstName, Salary FROM Employees;

SELECT FirstName, LastName FROM Employees;
