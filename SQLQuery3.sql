USE OrgDB; -- Using the Database created for Day - 2 assignment for referring the data

-- 1.List all employees older than 25.
/* 
	As I don't have FullName in the OrgDB database like in the example section of the assignment,
	so I'll combine FirstName and LastName using + and ' ' as FullName.
*/

SELECT FirstName + ' ' + LastName AS FullName, Age FROM org.Staff
WHERE Age > 25 
ORDER BY Age DESC;


-- 2.Return the latest branch (highest BranchId).

SELECT TOP 1 * FROM org.Branches ORDER BY BranchId DESC;


-- 3.List all unique branch cities.

SELECT DISTINCT City FROM org.Branches;

 