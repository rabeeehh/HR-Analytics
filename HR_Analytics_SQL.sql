
/*– 1. Create Database */
CREATE DATABASE IF NOT EXISTS HR_Analytics; USE
HR_Analytics;

/*2. Create Table Structure*/
 CREATE TABLE employees ( EmployeeNumber INT
PRIMARY KEY, Age INT, Attrition VARCHAR(10), BusinessTravel VARCHAR(50),
Department VARCHAR(50), Gender VARCHAR(10), JobRole VARCHAR(100),
HourlyRate INT, MonthlyIncome INT, TotalWorkingYears INT,
WorkLifeBalance INT, YearsSinceLastPromotion INT );
drop table employees;

CREATE TABLE hr1 (
Age INT,
Attrition VARCHAR(10),
BusinessTravel VARCHAR(50),
DailyRate INT,
Department VARCHAR(50),
DistanceFromHome INT,
Education INT,
EducationField VARCHAR(50),
EmployeeCount INT,
EmployeeNumber INT PRIMARY KEY,
EnvironmentSatisfaction INT,
Gender VARCHAR(10),
HourlyRate INT,
JobInvolvement INT,
JobLevel INT,
JobRole VARCHAR(100),
JobSatisfaction INT,
MaritalStatus VARCHAR(20)
);

CREATE TABLE hr2 (
EmployeeID INT,
MonthlyIncome INT,
MonthlyRate INT,
NumCompaniesWorked INT,
Over18 VARCHAR(5),
OverTime VARCHAR(5),
PercentSalaryHike INT,
PerformanceRating INT,
RelationshipSatisfaction INT,
StandardHours INT,
StockOptionLevel INT,
TotalWorkingYears INT,
TrainingTimesLastYear INT,
WorkLifeBalance INT,
YearsAtCompany INT,
YearsInCurrentRole INT,
YearsSinceLastPromotion INT,
YearsWithCurrManager INT
);

LOAD DATA LOCAL INFILE "C:/HR Data/HR_1.csv"
INTO TABLE hr1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA Local INFILE "C:/HR Data/HR_2.csv"
INTO TABLE hr2
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


SET GLOBAL local_infile = 1;

SHOW VARIABLES LIKE 'local_infile';

SELECT * 
FROM hr1
WHERE EmployeeNumber IS NULL;


UPDATE hr1
SET Attrition = TRIM(Attrition);

SET SQL_SAFE_UPDATES = 0;

SET SQL_SAFE_UPDATES = 1;

DELETE FROM hr2
WHERE MonthlyIncome = 0;

CREATE TABLE employees AS
SELECT *
FROM hr1 h1
JOIN hr2 h2
ON h1.EmployeeNumber = h2.EmployeeID;

SELECT COUNT(*) FROM employees;
SELECT * FROM employees;

/* 1. Average Attrition Rate by Department */

SELECT Department,
ROUND(AVG(CASE WHEN Attrition = 'yes' THEN 1 ELSE 0 END) * 100, 2) AS
Attrition_Rate_Percentage FROM employees GROUP BY Department;

/*– 2. Average Hourly Rate of Male Research Scientist */
SELECT
ROUND(AVG(HourlyRate), 2) AS Avg_Hourly_Rate FROM employees WHERE Gender
= 'Male' AND JobRole = 'Research Scientist';

/* 3. Attrition Rate vs Monthly Income */
SELECT Attrition,
ROUND(AVG(MonthlyIncome), 2) AS Avg_Monthly_Income FROM employees GROUP
BY Attrition;

/* 4. Average Working Years by Department */
SELECT Department,
ROUND(AVG(TotalWorkingYears), 2) AS Avg_Working_Years FROM employees
GROUP BY Department;

/* 5. Job Role vs Work Life Balance */
SELECT JobRole,
ROUND(AVG(WorkLifeBalance), 2) AS Avg_WorkLife_Balance FROM employees
GROUP BY JobRole ORDER BY Avg_WorkLife_Balance DESC;

/*6. Attrition Rate vs Years Since Last Promotion */
SELECT
YearsSinceLastPromotion, ROUND(AVG(CASE WHEN Attrition = 'yes' THEN 1
ELSE 0 END) * 100, 2) AS Attrition_Rate FROM employees GROUP BY
YearsSinceLastPromotion ORDER BY YearsSinceLastPromotion;
