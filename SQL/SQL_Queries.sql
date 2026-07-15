CREATE TABLE employee_attrition(
	Age INT NOT NULL,
    Attrition VARCHAR(10) NOT NULL,
    BusinessTravel VARCHAR(50),
    DailyRate INT,
    Department VARCHAR(50) NOT NULL,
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
    MaritalStatus VARCHAR(20),
    MonthlyIncome INT,
    MonthlyRate INT,
    NumCompaniesWorked INT,
    Over18 VARCHAR(5),
    OverTime VARCHAR(10),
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
    YearsWithCurrManager INT,
    AgeGroup VARCHAR(10)
);

SELECT * FROM employee_attrition;

-- 1. Total number of Employees in Company

SELECT COUNT(*) AS total_employees
FROM employee_attrition;

-- 2. Number of Employees left the company

SELECT COUNT(*) AS employees_left
FROM employee_attrition
WHERE Attrition= 'Yes';

-- 3. Percentage of Employees left the Company

SELECT ROUND(
	SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) *100.0
	/COUNT(*),
	2)AS attrition_rate
	FROM employee_attrition;

-- 4. Department wise Employee count 

SELECT Department,
		COUNT(*) AS employee_count
FROM employee_attrition
GROUP BY Department;

-- 5. Department wise Attrition count 

SELECT Department,
		COUNT(*) AS attrition_count
FROM employee_attrition
WHERE Attrition = 'Yes'
GROUP BY Department
ORDER BY attrition_count DESC;

-- 6. Department wise Attrition rate

SELECT Department,
		ROUND(
			COUNT(*)FILTER(WHERE Attrition = 'Yes')* 100.0
			/COUNT(*),
		2)AS attrition_rate
FROM employee_attrition
GROUP BY Department;

-- 7. Average salary by Attrition

SELECT Attrition,
		ROUND(AVG(MonthlyIncome),2)AS avg_salary
FROM employee_attrition
GROUP BY Attrition;

-- 8. Top 10 Highest Salaries

SELECT EmployeeNumber,
		MonthlyIncome
FROM employee_attrition
LIMIT 10;

-- 9. Averagge Age by Attrition

SELECT Attrition,
 		ROUND(AVG(Age),2)AS avg_age
FROM employee_attrition
GROUP BY Attrition;

-- 10. Count of Employees by Age Group

SELECT AgeGroup,
 		COUNT(*)AS employee_count
FROM employee_attrition
GROUP BY AgeGroup
ORDER BY AgeGroup ASC;

-- 11. OverTime vs Attrition

SELECT OverTime,
 		COUNT(*)AS attrition_count
FROM employee_attrition
WHERE Attrition = 'Yes'
GROUP BY OverTime;

-- 12. Job Satisfaction vs Attrition

SELECT JobSatisfaction,
		COUNT(*)AS attrition_count
FROM employee_attrition
WHERE Attrition = 'Yes'
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

-- 13. Job Role with Highest Attrition 

SELECT JobRole,
		COUNT(*)AS attrition_count
FROM employee_attrition
WHERE Attrition = 'Yes'
GROUP BY JobRole
ORDER BY attrition_count DESC;

-- 14. Rank Departments by Attrition 

SELECT Department,
       COUNT(*) AS attrition_count,
       RANK() OVER(
         ORDER BY COUNT(*) DESC
       ) AS rank
FROM employee_attrition
WHERE Attrition='Yes'
GROUP BY Department;

-- 15. Departments having more than 100 employees

SELECT Department,
      	COUNT(*)AS total_employees
FROM employee_attrition
GROUP BY Department
HAVING COUNT(*) > 100;

-- 16. Job Roles having employees more than 50

SELECT JobRole,
 		COUNT(*)AS total_employees
FROM employee_attrition
GROUP BY JobRole
HAVING COUNT(*) > 50
ORDER BY total_employees; 

-- 17. Departments having Average Salary Greater than $6000

SELECT Department,
		ROUND(AVG(MonthlyIncome),2)AS average_salary
FROM employee_attrition
GROUP BY Department
HAVING AVG(MonthlyIncome) > 6000
ORDER BY average_salary DESC;

-- 18. Job Roles having Average Job Satisfaction Greater Than 2.5

SELECT JobRole,
       ROUND(AVG(JobSatisfaction),2) AS average_job_satisfaction
FROM employee_attrition
GROUP BY JobRole
HAVING AVG(JobSatisfaction) > 2.5
ORDER BY average_job_satisfaction DESC;

-- 19. Level of Monthly Income using CASE WHEN

SELECT employeenumber,
       monthlyincome,
       CASE
           WHEN monthlyincome < 5000 THEN 'Low Salary'
           WHEN monthlyincome BETWEEN 5000 AND 10000 THEN 'Medium Salary'
           ELSE 'High Salary'
       END AS salary_category
FROM employee_attrition;

-- 20. Level of Experiance using CASE WHEN

SELECT employeenumber,
       totalworkingyears,
       CASE
           WHEN totalworkingyears < 5 THEN 'Fresher'
           WHEN totalworkingyears BETWEEN 5 AND 10 THEN 'Mid-Level'
           ELSE 'Experienced'
       END AS experience_level
FROM employee_attrition;

-- 21. Level of Age using CASE WHEN

SELECT employeenumber,
	   Age,
	   CASE
	   		WHEN Age < 30 THEN 'Young'
			WHEN Age BETWEEN 30 AND 45 THEN 'Middle Age'
			ELSE 'Senior'
	   END AS age_category
FROM employee_attrition;

-- 22. How many employees belong to each salary category (Low, Medium, High)

SELECT 
	CASE 
		WHEN  monthlyincome < 5000 THEN 'Low Salary'
        WHEN monthlyincome BETWEEN 5000 AND 10000 THEN 'Medium Salary'
        ELSE 'High Salary'
    END AS salary_category,
    COUNT(*) AS total_employees
FROM employee_attrition
GROUP BY salary_category
ORDER BY total_employees DESC;

-- 23. Attrition by Salary Category

SELECT 
	CASE 
		WHEN monthlyincome < 5000 THEN 'Low Salary'
		WHEN monthlyincome BETWEEN 5000 AND 10000 THEN 'Medium Salary'
		ELSE 'High Salary'
	END AS salary_category,
	COUNT(*) AS attrition_count
FROM employee_attrition
WHERE Attrition = 'Yes'
GROUP BY salary_category
ORDER BY attrition_count DESC;

-- 24. Employees Earning Above Company Average Salary

SELECT employeenumber,
	   department,
	   jobrole,
	   monthlyincome
FROM employee_attrition
WHERE monthlyincome >
(
	SELECT AVG(monthlyincome)
	FROM employee_attrition
)
ORDER BY monthlyincome DESC;

-- 25. Employees with Above Average Experience

SELECT employeenumber,
	   totalworkingyears,
	   department,
	   jobrole
FROM employee_attrition
WHERE totalworkingyears >
(
	SELECT AVG(totalworkingyears)
	FROM employee_attrition
)
ORDER BY totalworkingyears DESC;

-- 26. Employees Living Farther Than Average Distance

SELECT employeenumber,
	   distancefromhome,
	   department
FROM employee_attrition
WHERE distancefromhome >
(
	SELECT AVG(distancefromhome)
	FROM employee_attrition
)
ORDER BY distancefromhome DESC;

-- 27. Employees with Highest Monthly Income

SELECT employeenumber,
	   department,
	   jobrole,
	   monthlyincome
FROM employee_attrition
WHERE monthlyincome =
(
	SELECT MAX(monthlyincome)
	FROM employee_attrition
);

-- 28. Employees with Highest Experience

SELECT employeenumber,
	   totalworkingyears,
	   department,
	   jobrole
FROM employee_attrition
WHERE totalworkingyears = 
(
	SELECT MAX(totalworkingyears)
	FROM employee_attrition
);

-- 29. Employees Earning Above Company Average Salary (Using CTE)

WITH avg_salary AS
(
	SELECT AVG(monthlyincome) AS company_avg_salary
	FROM employee_attrition
)
SELECT employeenumber,
	   department,
	   jobrole,
	   monthlyincome
FROM employee_attrition,
	 avg_salary
WHERE monthlyincome > company_avg_salary
ORDER BY monthlyincome DESC;

-- 30. Employees with Above Average Experience (Using CTE)

WITH avg_experiance AS
(
	SELECT AVG(totalworkingyears) AS company_avg_experiance
	FROM employee_attrition
)
SELECT employeenumber,
	   totalworkingyears,
	   jobrole,
	   department
FROM employee_attrition,
	 avg_experiance
WHERE totalworkingyears > company_avg_experiance
ORDER BY totalworkingyears DESC;

-- 31. Department-wise Average Salary

WITH department_salary AS
(
	SELECT department,
			ROUND(AVG(monthlyincome),2) AS avg_salary
			FROM employee_attrition
			GROUP BY department
)
SELECT *
FROM department_salary
ORDER BY avg_salary DESC;

-- 32. Department-wise Attrition Count

WITH department_attrition AS
(
	SELECT department,
		COUNT(*) AS attrition_count
	FROM employee_attrition
	WHERE attrition = 'Yes'
	GROUP BY department
)
SELECT * 
FROM department_attrition
ORDER BY attrition_count DESC;

-- 33. Rank Employees by Monthly Income

SELECT employeenumber,
	   department,
	   jobrole,
	   monthlyincome,
	   RANK() OVER(ORDER BY monthlyincome DESC) AS salary_rank
FROM employee_attrition;

-- 34. Highest Paid Employees in Each Department

WITH department_salary_rank AS
(
	SELECT employeenumber,
		   department,
		   jobrole,
		   monthlyincome,
		   RANK() OVER(
			PARTITION BY department
			ORDER BY monthlyincome DESC
		   )AS salary_rank
	FROM employee_attrition
)
SELECT *
FROM department_salary_rank
WHERE salary_rank = 1;

-- 35. Most Experienced Employee in Each Department

WITH experience_rank AS
(
    SELECT employeenumber,
           department,
           totalworkingyears,
           RANK() OVER (
               PARTITION BY department
               ORDER BY totalworkingyears DESC
           ) AS experience_rank
    FROM employee_attrition
)

SELECT *
FROM experience_rank
WHERE experience_rank = 1;

-- 36. Assign Row Number to Employees

SELECT employeenumber,
	   monthlyincome,
	   ROW_NUMBER() OVER(
			ORDER BY monthlyincome DESC
	   )AS row_number 
FROM employee_attrition;

-- 37. Dense Rank by Salary

SELECT employeenumber,
	   monthlyincome,
	   DENSE_RANK() OVER(
			ORDER BY monthlyincome DESC
	   )AS dense_salary_rank
FROM employee_attrition;




