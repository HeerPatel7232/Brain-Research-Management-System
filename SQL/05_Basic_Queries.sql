/*============================================================

        Brain Research Management System
            File : 05_Basic_Queries.sql

Description:
This file contains commonly used SQL queries for
retrieving, filtering, sorting, and summarizing
research data.

============================================================*/


/*============================================================
1. Display all Research Labs
==============================================================*/

SELECT * FROM Research_Lab;


/*============================================================
2. Display all Researchers
==============================================================*/

SELECT * FROM Researcher;


/*============================================================
3. Display all Subjects
==============================================================*/

SELECT * FROM Subject;


/*============================================================
4. Display all Experiments
==============================================================*/

SELECT * FROM Experiment;


/*============================================================
5. Find Female Subjects
==============================================================*/

SELECT *
FROM Subject
WHERE gender='Female';


/*============================================================
6. Find Subjects older than 30
==============================================================*/

SELECT *
FROM Subject
WHERE age>30;


/*============================================================
7. Find Running Experiments
==============================================================*/

SELECT *
FROM Experiment
WHERE status='Running';


/*============================================================
8. Display Researchers ordered by Experience
==============================================================*/

SELECT *
FROM Researcher
ORDER BY experience_years DESC;


/*============================================================
9. Display Subjects ordered by Age
==============================================================*/

SELECT *
FROM Subject
ORDER BY age;


/*============================================================
10. Show Distinct Brain Scan Types
==============================================================*/

SELECT DISTINCT scan_type
FROM Brain_Scan;


/*============================================================
11. Top 5 Highest Funded Experiments
==============================================================*/

SELECT *
FROM Experiment
ORDER BY funding_amount DESC
LIMIT 5;


/*============================================================
12. Subjects between age 25 and 35
==============================================================*/

SELECT *
FROM Subject
WHERE age BETWEEN 25 AND 35;


/*============================================================
13. Researchers whose name starts with A
==============================================================*/

SELECT *
FROM Researcher
WHERE first_name LIKE 'A%';


/*============================================================
14. Researchers whose surname ends with a
==============================================================*/

SELECT *
FROM Researcher
WHERE last_name LIKE '%a';


/*============================================================
15. Diseases in Neurological category
==============================================================*/

SELECT *
FROM Disease
WHERE category='Neurological';


/*============================================================
16. Subjects having blood group A+
==============================================================*/

SELECT *
FROM Subject
WHERE blood_group='A+';


/*============================================================
17. Count total Subjects
==============================================================*/

SELECT COUNT(*) AS Total_Subjects
FROM Subject;


/*============================================================
18. Count total Researchers
==============================================================*/

SELECT COUNT(*) AS Total_Researchers
FROM Researcher;


/*============================================================
19. Average Age of Subjects
==============================================================*/

SELECT AVG(age) AS Average_Age
FROM Subject;


/*============================================================
20. Maximum Experience
==============================================================*/

SELECT MAX(experience_years)
AS Highest_Experience
FROM Researcher;


/*============================================================
21. Minimum Age
==============================================================*/

SELECT MIN(age)
AS Youngest_Subject
FROM Subject;


/*============================================================
22. Total Funding
==============================================================*/

SELECT SUM(funding_amount)
AS Total_Funding
FROM Experiment;


/*============================================================
23. Average Neurological Score
==============================================================*/

SELECT AVG(neurological_score)
AS Average_Score
FROM Pre_Scan_Test;


/*============================================================
24. Number of Subjects by Gender
==============================================================*/

SELECT gender,
COUNT(*) AS Total
FROM Subject
GROUP BY gender;


/*============================================================
25. Number of Researchers in each Designation
==============================================================*/

SELECT designation,
COUNT(*) AS Total
FROM Researcher
GROUP BY designation;


/*============================================================
26. Experiments with Funding above 8 Lakhs
==============================================================*/

SELECT experiment_name,
funding_amount
FROM Experiment
WHERE funding_amount>800000;


/*============================================================
27. Count Experiments by Status
==============================================================*/

SELECT status,
COUNT(*)
FROM Experiment
GROUP BY status;


/*============================================================
28. Brain Regions with High Activity
==============================================================*/

SELECT *
FROM Scan_Region
WHERE activity_level='High';


/*============================================================
29. Diseases having High Severity
==============================================================*/

SELECT *
FROM Disease
WHERE severity_level='High';


/*============================================================
30. Categories having more than 2 Diseases
==============================================================*/

SELECT category,
COUNT(*)
FROM Disease
GROUP BY category
HAVING COUNT(*)>2;
