/*============================================================

        Brain Research Management System
            File : 12_Indexes.sql

Description:
This file creates indexes to improve query performance.

============================================================*/


/*============================================================
Index on Researcher Email
==============================================================*/

CREATE INDEX idx_researcher_email
ON Researcher(email);



/*============================================================
Index on Experiment Status
==============================================================*/

CREATE INDEX idx_experiment_status
ON Experiment(status);



/*============================================================
Index on Subject Age
==============================================================*/

CREATE INDEX idx_subject_age
ON Subject(age);



/*============================================================
Index on Disease Name
==============================================================*/

CREATE INDEX idx_disease_name
ON Disease(disease_name);



/*============================================================
Composite Index
==============================================================*/

CREATE INDEX idx_scan_type_date
ON Brain_Scan(scan_type, scan_date);



/*============================================================
Show Indexes
==============================================================*/

SHOW INDEX FROM Researcher;

SHOW INDEX FROM Experiment;

SHOW INDEX FROM Subject;

SHOW INDEX FROM Disease;

SHOW INDEX FROM Brain_Scan;



/*============================================================
Drop Index Example
==============================================================*/

DROP INDEX idx_subject_age
ON Subject;



/*============================================================
Recreate Index
==============================================================*/

CREATE INDEX idx_subject_age
ON Subject(age);