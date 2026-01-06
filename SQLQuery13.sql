USE OrgDB
GO

-- 1.Execute a query and analyze the actual execution plan. (Describe in words)
SELECT * FROM org.Staff WHERE DepartmentId = 1;
GO

-- 2.Identify which operations (Scan vs Seek) are happening. (Describe in words)`
CREATE NONCLUSTERED INDEX IX_Staff_StaffId
ON org.Staff (StaffId);

SELECT * FROM org.Staff WHERE StaffId = 1;
GO

--3.Implement TRY…CATCH to handle an update on a non-existent department.
CREATE PROCEDURE SpUpdateStaffDepartment
    @StaffId INT,
    @NewDepartmentId INT
AS
BEGIN
    BEGIN TRY
        UPDATE org.Staff
        SET DepartmentId = @NewDepartmentId
        WHERE StaffId = @StaffId;
    END TRY
    BEGIN CATCH
        PRINT 'Error occurred while updating department';
        PRINT ERROR_MESSAGE();
    END CATCH
END;
GO

EXEC SpUpdateStaffDepartment
    @StaffId = 1,
    @NewDepartmentId = 99;  -- Does not exist
GO
