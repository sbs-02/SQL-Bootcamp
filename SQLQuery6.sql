USE OrgDB -- Using the Database created for Day - 2 assignment for referring the data
GO

-- 1.List all employees with their branch names (INNER JOIN).
SELECT
    s.StaffId,
    s.FirstName + ' ' + s.LastName AS FullName,
    b.BranchName
FROM org.Staff AS s
INNER JOIN org.Branches AS b
    ON s.BranchId = b.BranchId;
GO

-- 2.List all branches with or without employees (LEFT JOIN).
/*
    In this case, there are no branches currently without employees(staffs).
    All branches have staffs.
*/
-- left join staff
SELECT
    b.BranchId,
    b.BranchName,
-- staff info if exists; NULL otherwise
    s.StaffId,
    s.FirstName + ' ' + s.LastName AS FullName
FROM org.Branches AS b
LEFT JOIN org.Staff AS s
    ON b.BranchId = s.BranchId
ORDER BY b.BranchId, s.StaffId;
GO

-- 3.List all employees including unassigned branches (RIGHT JOIN).
/*
    In this case, there are no employees currently which aren't assigned to a branch.
    All the employees are assigned to a branch.
*/
SELECT
    s.StaffId,
    s.FirstName + ' ' + s.LastName AS FullName,
    s.BranchId,
    b.BranchName
FROM org.Branches AS b
RIGHT JOIN org.Staff AS s
    ON s.BranchId = b.BranchId
ORDER BY s.StaffId;
GO
