USE OrgDB;
GO

-- 1.Create a non-clustered index on Salary and test query performance.
CREATE NONCLUSTERED INDEX IX_Staff_Salary
ON org.Staff (Salary);
GO

SELECT *
FROM org.Staff
WHERE Salary > 50000;
GO

--3.Rewrite a query to reduce table scans.
SELECT StaffId, FirstName, LastName, Salary
FROM org.Staff
WHERE Salary > 50000;
GO