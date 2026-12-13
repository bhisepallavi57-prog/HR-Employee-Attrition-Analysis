CREATE DATABASE  hr_analytics;
use  hr_analytics;

select * from hr_employee_attrition;


DESCRIBE hr_employee_attrition;

SHOW TABLES;

ALTER TABLE hr_employee_attrition
CHANGE COLUMN `ï»¿Age` Age INT;

SELECT Age, Gender, Department
FROM hr_employee_attrition;

## Total Employees
SELECT COUNT(*) AS Total_Employees
FROM hr_employee_attrition;

##
SELECT COUNT(*) AS Employees_Left
FROM hr_employee_attrition
WHERE Attrition = 'Yes';

select count(*) as employees_stayed
from hr_employee_attrition
where attrition ='NO';

SELECT Department ,count(*) as Total_Employees
from hr_employee_attrition
group by Department;


select Department,count(*) as Total_Employees
from hr_employee_attrition
where attrition = 'no'
GROUP BY Department;

select Department ,count(*) as Total_Employees
from hr_employee_attrition
where attrition ='YES'
GROUP BY Department;


SELECT Department, COUNT(*) AS Total_Employees
FROM hr_employee_attrition
GROUP BY Department;

select Gender, count(*) AS Total_Employees
from hr_employee_attrition
group by Gender;

select Department,Attrition, count(*) AS employees_count
from hr_employee_attrition
group by Department,Attrition;

select Gender,Attrition, count(*) as Employee_Count
from hr_employee_attrition
group by Gender,Attrition;

SELECT Gender,COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM hr_employee_attrition
GROUP BY Gender;

SELECT
    JobRole,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_employee_attrition
GROUP BY JobRole
ORDER BY Attrition_Rate DESC;

SELECT
    OverTime,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_employee_attrition
GROUP BY OverTime;

SELECT
    CASE
        WHEN MonthlyIncome < 3000 THEN 'Low Salary'
        WHEN MonthlyIncome BETWEEN 3000 AND 7000 THEN 'Medium Salary'
        ELSE 'High Salary'
    END AS Salary_Group,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_employee_attrition
GROUP BY Salary_Group
ORDER BY Attrition_Rate DESC;


SELECT
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM hr_employee_attrition;

SELECT
    CASE
        WHEN YearsAtCompany <= 2 THEN '0-2 Years'
        WHEN YearsAtCompany BETWEEN 3 AND 5 THEN '3-5 Years'
        WHEN YearsAtCompany BETWEEN 6 AND 10 THEN '6-10 Years'
        ELSE '10+ Years'
    END AS Experience_Group,

    COUNT(*) AS Total_Employees,

    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,

    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate

FROM hr_employee_attrition
GROUP BY Experience_Group
ORDER BY Attrition_Rate DESC;

SELECT
    JobSatisfaction,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_employee_attrition
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

SELECT
    CASE
        WHEN DistanceFromHome <= 5 THEN 'Near (0-5)'
        WHEN DistanceFromHome BETWEEN 6 AND 15 THEN 'Medium (6-15)'
        ELSE 'Far (16+)'
    END AS Distance_Group,

    COUNT(*) AS Total_Employees,

    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,

    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate

FROM hr_employee_attrition
GROUP BY Distance_Group
ORDER BY Attrition_Rate DESC;

SELECT
    BusinessTravel,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_employee_attrition
GROUP BY BusinessTravel
ORDER BY Attrition_Rate DESC;

SELECT
    WorkLifeBalance,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM hr_employee_attrition
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance; 

SELECT
    COUNT(*) AS Total_Employees,

    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,

    SUM(CASE WHEN Attrition = 'No' THEN 1 ELSE 0 END) AS Employees_Stayed,

    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate

FROM hr_employee_attrition;