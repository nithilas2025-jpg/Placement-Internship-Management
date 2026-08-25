CREATE DATABASE placement_management;

USE placement_management;

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Department VARCHAR(50),
    CGPA DECIMAL(3,2),
    Graduation_Year INT
);

CREATE TABLE Company (
    Company_ID INT PRIMARY KEY,
    Company_Name VARCHAR(100) NOT NULL,
    Location VARCHAR(100),
    Industry VARCHAR(100)
);

CREATE TABLE Job (
    Job_ID INT PRIMARY KEY,
    Company_ID INT,
    Job_Title VARCHAR(100),
    Type VARCHAR(30),
    Salary DECIMAL(10,2),
    Eligibility_CGPA DECIMAL(3,2),
    FOREIGN KEY (Company_ID) REFERENCES Company(Company_ID)
);

CREATE TABLE Application (
    Application_ID INT PRIMARY KEY,
    Student_ID INT,
    Job_ID INT,
    Application_Date DATE,
    Status VARCHAR(30),
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),
    FOREIGN KEY (Job_ID) REFERENCES Job(Job_ID)
);

CREATE TABLE Interview (
    Interview_ID INT PRIMARY KEY,
    Application_ID INT,
    Interview_Date DATE,
    Result VARCHAR(30),
    FOREIGN KEY (Application_ID) REFERENCES Application(Application_ID)
);

CREATE TABLE Selection (
    Selection_ID INT PRIMARY KEY,
    Application_ID INT,
    Package DECIMAL(10,2),
    Joining_Date DATE,
    FOREIGN KEY (Application_ID) REFERENCES Application(Application_ID)
);