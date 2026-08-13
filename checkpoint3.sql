USE database_checkpoint;

-- 1. Retrieve the names of employees assigned to more than one project, including total project count
SELECT 
    e.Name AS Employee_Name, 
    COUNT(ep.Project_Num_P) AS Total_Projects
FROM Employee e
JOIN Employee_Project ep ON e.Num_E = ep.Employee_Num_E
GROUP BY e.Num_E, e.Name
HAVING COUNT(ep.Project_Num_P) > 1;


-- 2. Retrieve the list of projects managed by each department, including department label and manager's name
SELECT 
    d.Label AS Department_Label, 
    d.Manager_Name, 
    p.Title AS Project_Title
FROM Department d
JOIN Project p ON d.Num_S = p.Department_Num_S;


-- 3. Retrieve the names of employees working on "Website Redesign", including their roles
SELECT 
    e.Name AS Employee_Name, 
    ep.Role
FROM Employee e
JOIN Employee_Project ep ON e.Num_E = ep.Employee_Num_E
JOIN Project p ON ep.Project_Num_P = p.Num_P
WHERE p.Title = 'Website Redesign';


-- 4. Retrieve the department with the highest number of employees, including label, manager name, and total count
SELECT TOP 1
    d.Label AS Department_Label, 
    d.Manager_Name, 
    COUNT(e.Num_E) AS Total_Employees
FROM Department d
LEFT JOIN Employee e ON d.Num_S = e.Department_Num_S
GROUP BY d.Num_S, d.Label, d.Manager_Name
ORDER BY Total_Employees DESC;


-- 5. Retrieve names and positions of employees earning salary > 60,000, including department names
SELECT 
    e.Name AS Employee_Name, 
    e.Position, 
    d.Label AS Department_Label
FROM Employee e
JOIN Department d ON e.Department_Num_S = d.Num_S
WHERE e.Salary > 60000;


-- 6. Retrieve the number of employees assigned to each project, including project title
SELECT 
    p.Title AS Project_Title, 
    COUNT(ep.Employee_Num_E) AS Total_Employees
FROM Project p
LEFT JOIN Employee_Project ep ON p.Num_P = ep.Project_Num_P
GROUP BY p.Num_P, p.Title;


-- 7. Retrieve a summary of roles employees have across different projects
SELECT 
    e.Name AS Employee_Name, 
    p.Title AS Project_Title, 
    ep.Role
FROM Employee e
JOIN Employee_Project ep ON e.Num_E = ep.Employee_Num_E
JOIN Project p ON ep.Project_Num_P = p.Num_P;


-- 8. Retrieve total salary expenditure for each department, including department label and manager name
SELECT 
    d.Label AS Department_Label, 
    d.Manager_Name, 
    SUM(e.Salary) AS Total_Salary_Expenditure
FROM Department d
LEFT JOIN Employee e ON d.Num_S = e.Department_Num_S
GROUP BY d.Num_S, d.Label, d.Manager_Name;