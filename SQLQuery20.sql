USE OrgDB
GO

-- 1.Create a pivot result showing employee count per salary range per department.

-- First we create Salary ranges:
SELECT
    DepartmentId,
    CASE
        WHEN Salary < 50000 THEN 'Below_50K'
        WHEN Salary BETWEEN 50000 AND 69999 THEN '50K_69K'
        ELSE '70K_Above'
    END AS SalaryRange
FROM org.Staff;

-- Pivot the salary ranges into columns:
SELECT * FROM
(
    SELECT
        DepartmentId,
        CASE
            WHEN Salary < 50000 THEN 'Below_50K'
            WHEN Salary BETWEEN 50000 AND 69999 THEN '50K_69K'
            ELSE '70K_Above'
        END AS SalaryRange
    FROM org.Staff
) AS SourceTable
PIVOT
(
    COUNT(SalaryRange)
    FOR SalaryRange IN ([Below_50K], [50K_69K], [70K_Above])
) AS PivotTable;

-- 2.Unpivot the pivoted result to restore the original data format.
SELECT
    DepartmentId,
    SalaryRange,
    StaffCount
FROM
(
    SELECT
        DepartmentId,
        [Below_50K],
        [50K_69K],
        [70K_Above]
    FROM
    (
        SELECT
            DepartmentId,
            CASE
                WHEN Salary < 50000 THEN 'Below_50K'
                WHEN Salary BETWEEN 50000 AND 69999 THEN '50K_69K'
                ELSE '70K_Above'
            END AS SalaryRange
        FROM org.Staff
    ) AS SourceTable
    PIVOT
    (
        COUNT(SalaryRange)
        FOR SalaryRange IN ([Below_50K], [50K_69K], [70K_Above])
    ) AS PivotTable
) p
UNPIVOT
(
    StaffCount FOR SalaryRange IN ([Below_50K], [50K_69K], [70K_Above])
) AS UnpivotTable;

-- 3.Write a dynamic pivot query to generate salary-based reports with variable columns.
DECLARE @cols NVARCHAR(MAX);
DECLARE @query NVARCHAR(MAX);

SET @cols = STUFF(
(
    SELECT DISTINCT
        ',' + QUOTENAME(
            CASE
                WHEN Salary < 50000 THEN 'Below_50K'
                WHEN Salary BETWEEN 50000 AND 69999 THEN '50K_69K'
                ELSE '70K_Above'
            END
        )
    FROM org.Staff
    FOR XML PATH(''), TYPE
).value('.', 'NVARCHAR(MAX)'), 1, 1, '');

SET @query = '
SELECT DepartmentId, ' + @cols + '
FROM
(
    SELECT
        DepartmentId,
        CASE
            WHEN Salary < 50000 THEN ''Below_50K''
            WHEN Salary BETWEEN 50000 AND 69999 THEN ''50K_69K''
            ELSE ''70K_Above''
        END AS SalaryRange
    FROM org.Staff
) AS SourceTable
PIVOT
(
    COUNT(SalaryRange)
    FOR SalaryRange IN (' + @cols + ')
) AS PivotTable;
';

EXEC (@query);