/*============================================================

        Brain Research Management System
            File : 06_Advanced_Queries.sql

Description:
Advanced SQL queries for analysis and reporting.

============================================================*/


/*============================================================
1. Display Subjects with their Diseases
==============================================================*/

SELECT
s.subject_id,
CONCAT(s.first_name,' ',s.last_name) AS Subject_Name,
d.disease_name
FROM Subject s
JOIN Subject_Disease sd
ON s.subject_id = sd.subject_id
JOIN Disease d
ON sd.disease_id = d.disease_id;


/*============================================================
2. Display Researchers with their Labs
==============================================================*/

SELECT
r.researcher_id,
CONCAT(r.first_name,' ',r.last_name) AS Researcher,
l.lab_name
FROM Researcher r
JOIN Research_Lab l
ON r.lab_id = l.lab_id;


/*============================================================
3. Display Experiments and their Labs
==============================================================*/

SELECT
e.experiment_name,
l.lab_name
FROM Experiment e
JOIN Research_Lab l
ON e.lab_id = l.lab_id;


/*============================================================
4. Subjects and their Brain Scan Details
==============================================================*/

SELECT
s.first_name,
s.last_name,
b.scan_type,
b.scan_date
FROM Subject s
JOIN Brain_Scan b
ON s.subject_id = b.subject_id;


/*============================================================
5. Subjects participating in Experiments
==============================================================*/

SELECT
e.experiment_name,
CONCAT(s.first_name,' ',s.last_name) AS Subject_Name
FROM Participation p
JOIN Experiment e
ON p.experiment_id=e.experiment_id
JOIN Subject s
ON p.subject_id=s.subject_id;


/*============================================================
6. Researchers working on Experiments
==============================================================*/

SELECT
CONCAT(r.first_name,' ',r.last_name) AS Researcher,
e.experiment_name,
w.role
FROM Works_On w
JOIN Researcher r
ON w.researcher_id=r.researcher_id
JOIN Experiment e
ON w.experiment_id=e.experiment_id;


/*============================================================
7. Number of Researchers in each Lab
==============================================================*/

SELECT
l.lab_name,
COUNT(*) AS Total_Researchers
FROM Researcher r
JOIN Research_Lab l
ON r.lab_id=l.lab_id
GROUP BY l.lab_name;


/*============================================================
8. Lab having Maximum Researchers
==============================================================*/

SELECT
lab_name,
COUNT(*) AS Total
FROM Researcher r
JOIN Research_Lab l
ON r.lab_id=l.lab_id
GROUP BY lab_name
ORDER BY Total DESC
LIMIT 1;


/*============================================================
9. Disease affecting Maximum Subjects
==============================================================*/

SELECT
d.disease_name,
COUNT(*) AS Total_Patients
FROM Subject_Disease sd
JOIN Disease d
ON sd.disease_id=d.disease_id
GROUP BY d.disease_name
ORDER BY Total_Patients DESC;


/*============================================================
10. Average Age by Disease
==============================================================*/

SELECT
d.disease_name,
AVG(s.age) AS Average_Age
FROM Subject s
JOIN Subject_Disease sd
ON s.subject_id=sd.subject_id
JOIN Disease d
ON d.disease_id=sd.disease_id
GROUP BY d.disease_name;


/*============================================================
11. Experiment with Highest Funding
==============================================================*/

SELECT *
FROM Experiment
WHERE funding_amount=
(
SELECT MAX(funding_amount)
FROM Experiment
);


/*============================================================
12. Subjects with Above Average Age
==============================================================*/

SELECT *
FROM Subject
WHERE age>
(
SELECT AVG(age)
FROM Subject
);


/*============================================================
13. Researchers with Experience above Average
==============================================================*/

SELECT *
FROM Researcher
WHERE experience_years>
(
SELECT AVG(experience_years)
FROM Researcher
);


/*============================================================
14. Brain Regions involved in Scans
==============================================================*/

SELECT
b.region_name,
COUNT(*) AS Usage_Count
FROM Brain_Region b
JOIN Scan_Region sr
ON b.region_id=sr.region_id
GROUP BY b.region_name;


/*============================================================
15. Most Frequently Analyzed Brain Region
==============================================================*/

SELECT
b.region_name,
COUNT(*) AS Total
FROM Brain_Region b
JOIN Scan_Region sr
ON b.region_id=sr.region_id
GROUP BY b.region_name
ORDER BY Total DESC
LIMIT 1;


/*============================================================
16. Subjects with High Activity Regions
==============================================================*/

SELECT DISTINCT
s.first_name,
s.last_name
FROM Subject s
JOIN Brain_Scan bs
ON s.subject_id=bs.subject_id
JOIN Scan_Region sr
ON bs.scan_id=sr.scan_id
WHERE sr.activity_level='High';


/*============================================================
17. Experiments having more than 1 Participant
==============================================================*/

SELECT
e.experiment_name,
COUNT(*) AS Participants
FROM Participation p
JOIN Experiment e
ON p.experiment_id=e.experiment_id
GROUP BY e.experiment_name
HAVING COUNT(*) > 1;


/*============================================================
18. Researchers not assigned to any Experiment
==============================================================*/

SELECT
r.researcher_id,
r.first_name
FROM Researcher r
LEFT JOIN Works_On w
ON r.researcher_id=w.researcher_id
WHERE w.experiment_id IS NULL;


/*============================================================
19. Subjects with Neurological Diseases
==============================================================*/

SELECT
s.first_name,
s.last_name,
d.disease_name
FROM Subject s
JOIN Subject_Disease sd
ON s.subject_id=sd.subject_id
JOIN Disease d
ON sd.disease_id=d.disease_id
WHERE d.category='Neurological';


/*============================================================
20. Experiment-wise Participant Count
==============================================================*/

SELECT
e.experiment_name,
COUNT(*) AS Total_Participants
FROM Participation p
JOIN Experiment e
ON p.experiment_id=e.experiment_id
GROUP BY e.experiment_name;