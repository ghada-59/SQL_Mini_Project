Create DATABASE database_checkpoint;
use database_checkpoint;
-- 1. Create Department Table
CREATE TABLE Department (
    Num_S INT PRIMARY KEY IDENTITY(1,1),
    Label VARCHAR(255) NOT NULL,
    Manager_Name VARCHAR(255)
);
-- 2. Create Employee Table
CREATE TABLE Employee (
    Num_E INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(255) NOT NULL,
    Position VARCHAR(255),
    Salary DECIMAL(10, 2),
    Department_Num_S INT,
    FOREIGN KEY (Department_Num_S) REFERENCES Department(Num_S)
);
-- 3. Create Project Table
CREATE TABLE Project (
    Num_P INT PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Start_Date DATE,
    End_Date DATE,
    Department_Num_S INT,
    FOREIGN KEY (Department_Num_S) REFERENCES Department(Num_S)
);
-- 4. Create Employee_Project Table 
CREATE TABLE Employee_Project (
    Employee_Num_E INT,
    Project_Num_P INT,
    Role VARCHAR(255),
    PRIMARY KEY (Employee_Num_E, Project_Num_P),
    FOREIGN KEY (Employee_Num_E) REFERENCES Employee(Num_E),
    FOREIGN KEY (Project_Num_P) REFERENCES Project(Num_P)
);