USE OrgDB;
GO

-- 1.Use MERGE to update salaries and insert new employees from a staging table.

--To check the table before Update + Insert:
SELECT StaffId, FirstName, LastName, Salary
FROM org.Staff
ORDER BY StaffId;
GO

MERGE org.Staff AS Target
USING (
    VALUES
        (1, 'Saksham', 'Dangol', 110000),
        (13, 'Prakash', 'Shrestha', 65000)
) AS Source (StaffId, FirstName, LastName, Salary)
ON Target.StaffId = Source.StaffId

WHEN MATCHED THEN
    UPDATE SET Target.Salary = Source.Salary

WHEN NOT MATCHED BY TARGET THEN
    INSERT (StaffId, FirstName, LastName, Salary, Age, Email, BranchId, HireDate)
    VALUES (
        Source.StaffId,
        Source.FirstName,
        Source.LastName,
        Source.Salary,
        28,
        Source.FirstName + '.' + Source.LastName + '@gmail.com',
        1,
        GETDATE()
    );
GO

--To check the table after Update + Insert:
SELECT StaffId, FirstName, LastName, Salary
FROM org.Staff
ORDER BY StaffId;
GO

-- 2.Write a MERGE statement to delete employees not present in the source dataset.

-- Source Dataset (Active Staff IDs): 1, 2, 3
MERGE org.Staff AS Target
USING (
    VALUES
        (1),
        (2),
        (3)
) AS Source (StaffId)
ON Target.StaffId = Source.StaffId

WHEN NOT MATCHED BY SOURCE THEN
    DELETE;
GO

-- To check the table after Delete:
SELECT StaffId, FirstName
FROM org.Staff;
GO

