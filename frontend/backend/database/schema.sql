CREATE TABLE Student (
    Student_ID NUMBER PRIMARY KEY,
    Name VARCHAR2(100) NOT NULL,
    Email VARCHAR2(100) UNIQUE,
    Department VARCHAR2(50),
    CGPA NUMBER(3,2),
    Graduation_Year NUMBER(4)
);

CREATE TABLE Company (
    Company_ID NUMBER PRIMARY KEY,
    Company_Name VARCHAR2(100) NOT NULL,
    Location VARCHAR2(100),
    Industry VARCHAR2(100)
);

CREATE TABLE Job (
    Job_ID NUMBER PRIMARY KEY,
    Company_ID NUMBER,
    Job_Title VARCHAR2(100),
    Type VARCHAR2(30),
    Salary NUMBER(10,2),
    Eligibility_CGPA NUMBER(3,2),
    CONSTRAINT fk_job_company
        FOREIGN KEY (Company_ID)
        REFERENCES Company(Company_ID)
);

CREATE TABLE Application (
    Application_ID NUMBER PRIMARY KEY,
    Student_ID NUMBER,
    Job_ID NUMBER,
    Application_Date DATE,
    Status VARCHAR2(30),
    CONSTRAINT fk_app_student
        FOREIGN KEY (Student_ID)
        REFERENCES Student(Student_ID),
    CONSTRAINT fk_app_job
        FOREIGN KEY (Job_ID)
        REFERENCES Job(Job_ID)
);

CREATE TABLE Interview (
    Interview_ID NUMBER PRIMARY KEY,
    Application_ID NUMBER,
    Interview_Date DATE,
    Result VARCHAR2(30),
    CONSTRAINT fk_interview_application
        FOREIGN KEY (Application_ID)
        REFERENCES Application(Application_ID)
);

CREATE TABLE Selection (
    Selection_ID NUMBER PRIMARY KEY,
    Application_ID NUMBER,
    Package NUMBER(10,2),
    Joining_Date DATE,
    CONSTRAINT fk_selection_application
        FOREIGN KEY (Application_ID)
        REFERENCES Application(Application_ID)
);