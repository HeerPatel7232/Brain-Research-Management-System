/*============================================================

        Brain Research Management System
            File : 07_Views.sql

Description:
This file creates SQL Views that simplify frequently
used queries for researchers and administrators.

============================================================*/


/*============================================================
1. View: Researcher and their Labs
==============================================================*/

CREATE VIEW Researcher_Lab_View AS
SELECT
    r.researcher_id,
    CONCAT(r.first_name,' ',r.last_name) AS researcher_name,
    r.designation,
    l.lab_name,
    l.location
FROM Researcher r
JOIN Research_Lab l
ON r.lab_id = l.lab_id;


/*============================================================
2. View: Subject Disease Information
==============================================================*/

CREATE VIEW Subject_Disease_View AS
SELECT
    s.subject_id,
    CONCAT(s.first_name,' ',s.last_name) AS subject_name,
    d.disease_name,
    d.category,
    sd.treatment_status
FROM Subject s
JOIN Subject_Disease sd
ON s.subject_id = sd.subject_id
JOIN Disease d
ON sd.disease_id = d.disease_id;


/*============================================================
3. View: Experiment Summary
==============================================================*/

CREATE VIEW Experiment_Summary_View AS
SELECT
    e.experiment_id,
    e.experiment_name,
    l.lab_name,
    e.status,
    e.funding_amount
FROM Experiment e
JOIN Research_Lab l
ON e.lab_id = l.lab_id;


/*============================================================
4. View: Brain Scan Details
==============================================================*/

CREATE VIEW Brain_Scan_View AS
SELECT
    bs.scan_id,
    CONCAT(s.first_name,' ',s.last_name) AS subject_name,
    bs.scan_type,
    bs.scan_date,
    bs.scan_result,
    bs.technician_name
FROM Brain_Scan bs
JOIN Subject s
ON bs.subject_id = s.subject_id;


/*============================================================
5. View: Researcher Assignment
==============================================================*/

CREATE VIEW Researcher_Assignment_View AS
SELECT
    CONCAT(r.first_name,' ',r.last_name) AS researcher_name,
    e.experiment_name,
    w.role
FROM Works_On w
JOIN Researcher r
ON w.researcher_id = r.researcher_id
JOIN Experiment e
ON w.experiment_id = e.experiment_id;


/*============================================================
6. View: High Funding Experiments
==============================================================*/

CREATE VIEW High_Funding_Experiments AS
SELECT
    experiment_name,
    funding_amount,
    status
FROM Experiment
WHERE funding_amount > 1000000;


/*============================================================
7. View: High Risk Subjects
==============================================================*/

CREATE VIEW High_Risk_Subjects AS
SELECT
    CONCAT(s.first_name,' ',s.last_name) AS subject_name,
    d.disease_name,
    d.severity_level
FROM Subject s
JOIN Subject_Disease sd
ON s.subject_id = sd.subject_id
JOIN Disease d
ON sd.disease_id = d.disease_id
WHERE d.severity_level IN ('High','Critical');


/*============================================================
8. View: Scan Region Analysis
==============================================================*/

CREATE VIEW Scan_Region_Analysis AS
SELECT
    bs.scan_id,
    br.region_name,
    sr.activity_level,
    sr.observation
FROM Scan_Region sr
JOIN Brain_Scan bs
ON sr.scan_id = bs.scan_id
JOIN Brain_Region br
ON sr.region_id = br.region_id;


/*============================================================
Testing the Views
==============================================================*/

SELECT * FROM Researcher_Lab_View;
SELECT * FROM Subject_Disease_View;
SELECT * FROM Experiment_Summary_View;
SELECT * FROM Brain_Scan_View;
SELECT * FROM Researcher_Assignment_View;
SELECT * FROM High_Funding_Experiments;
SELECT * FROM High_Risk_Subjects;
SELECT * FROM Scan_Region_Analysis;