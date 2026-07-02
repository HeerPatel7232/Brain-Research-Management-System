/*============================================================

        Brain Research Management System
            File : 11_Transactions.sql

Description:
This file demonstrates transaction management using
START TRANSACTION, COMMIT, ROLLBACK, and SAVEPOINT.

============================================================*/


/*============================================================
Transaction 1 : Update Experiment Funding
==============================================================*/

START TRANSACTION;

UPDATE Experiment
SET funding_amount = funding_amount + 100000
WHERE experiment_id = 2;

COMMIT;



/*============================================================
Transaction 2 : Rollback Example
==============================================================*/

START TRANSACTION;

UPDATE Subject
SET weight = 120
WHERE subject_id = 5;

ROLLBACK;



/*============================================================
Transaction 3 : Savepoint Example
==============================================================*/

START TRANSACTION;

UPDATE Researcher
SET experience_years = experience_years + 1
WHERE researcher_id = 3;

SAVEPOINT sp1;

UPDATE Researcher
SET designation = 'Senior Scientist'
WHERE researcher_id = 3;

ROLLBACK TO sp1;

COMMIT;



/*============================================================
Transaction 4 : Add New Participant
==============================================================*/

START TRANSACTION;

INSERT INTO Participation
(experiment_id, subject_id, participation_date)

VALUES
(2,5,CURDATE());

COMMIT;



/*============================================================
Transaction 5 : Multiple Updates
==============================================================*/

START TRANSACTION;

UPDATE Experiment
SET status='Completed'
WHERE experiment_id=5;

UPDATE Researcher
SET designation='Lead Scientist'
WHERE researcher_id=8;

COMMIT;



/*============================================================
Verification Queries
==============================================================*/

SELECT * FROM Experiment;

SELECT * FROM Researcher;

SELECT * FROM Participation;
