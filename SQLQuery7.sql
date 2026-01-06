USE OrgDB -- Using the Database created for Day - 2 assignment for referring the data
GO

-- Create a table that will store JSON.
CREATE TABLE org.JsonData (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Data NVARCHAR(MAX)
);
GO

-- 1.  Insert 3 JSON records representing staffs.
-- Stores one JSON document as a single NVARCHAR value.
INSERT INTO org.JsonData (Data) VALUES
(N'{"StaffId":1,"FullName":"Saksham Dangol","Dept":"IT","Salary":100000}'),
(N'{"StaffId":2,"FullName":"Anita Magar","Dept":"HR","Salary":58000}'),
(N'{"StaffId":3,"FullName":"Ram Koirala","Dept":"Admin","Salary":55000}');
GO

-- 2.Extract FullName and Dept using JSON_VALUE.
SELECT 
    Id,
    JSON_VALUE(Data, '$.FullName') AS FullName,
    JSON_VALUE(Data, '$.Dept') AS Dept
FROM org.JsonData;
GO

-- 3.Convert one JSON record into a table format using OPENJSON.
SELECT *
FROM OPENJSON(
    (SELECT Data FROM org.JsonData WHERE Id = 1)
)
WITH (
    StaffId  INT             '$.StaffId',
    FullName NVARCHAR(200)   '$.FullName',
    Dept     NVARCHAR(50)    '$.Dept',
    Salary   INT             '$.Salary'
);
GO


