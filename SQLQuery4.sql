USE OrgDB -- Using the Database created for Day - 2 assignment for referring the data
GO

-- 1.Categorize employees as Junior, Mid-Level, Senior using CASE.

SELECT StaffId,
FirstName + ' ' + LastName AS FullName,
Age,
  CASE
    WHEN Age < 25 THEN 'Junior'
    WHEN Age BETWEEN 25 AND 40 THEN 'Mid-Level'
    ELSE 'Senior'
  END AS LevelCategory
FROM org.Staff;

-- 2.Calculate average age.

SELECT AVG(CAST(Age AS FLOAT)) AS AverageAge 
FROM org.Staff;

-- 3.Create EmailId by combining FullName (without spaces) and Age (e.g., JohnDoe25@example.com).

/*
    As I already have an email column and emails for the staffs in the Staff TABLE, I would like to add a new
    generatedEmail column to the table for this assignment.
*/

ALTER TABLE org.Staff
ADD GeneratedEmail NVARCHAR(100); -- add a new column to store generatedEmail

UPDATE org.Staff
SET GeneratedEmail =
    REPLACE(FirstName + LastName, ' ', '')   
    + CAST(Age AS NVARCHAR(2)) -- converts the Age(integer) to text("..")               
    + '@gmail.com';  

ALTER TABLE org.Staff
ALTER COLUMN GeneratedEmail NVARCHAR(100) NOT NULL; -- so that generatedEmail is not null

SELECT StaffId, FirstName, LastName, Age, GeneratedEmail
FROM org.Staff;