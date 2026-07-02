/*============================================================

        Brain Research Management System
        File : 08_Stored_Procedures.sql

Description:
This file contains stored procedures that automate
commonly performed database operations.

============================================================*/

DELIMITER $$

/*============================================================
1. Display Subject Details using Subject ID
==============================================================*/

CREATE PROCEDURE GetSubjectDetails(
    IN p_subject_id INT
)
BEGIN

    SELECT *
    FROM Subject
    WHERE subject_id = p_subject_id;

END $$


/*============================================================
2. Display Researchers working in a Lab
==============================================================*/

CREATE PROCEDURE GetResearchersByLab(
    IN p_lab_id INT
)
BEGIN

    SELECT
        researcher_id,
        CONCAT(first_name,' ',last_name) AS researcher_name,
        designation,
        specialization
    FROM Researcher
    WHERE lab_id = p_lab_id;

END $$


/*============================================================
3. Display Experiments by Status
==============================================================*/

CREATE PROCEDURE GetExperimentsByStatus(
    IN p_status VARCHAR(30)
)
BEGIN

    SELECT *
    FROM Experiment
    WHERE status = p_status;

END $$


/*============================================================
4. Display Subjects suffering from a Disease
==============================================================*/

CREATE PROCEDURE GetSubjectsByDisease(
    IN p_disease_name VARCHAR(100)
)
BEGIN

    SELECT
        s.subject_id,
        CONCAT(s.first_name,' ',s.last_name) AS subject_name,
        d.disease_name
    FROM Subject s
    JOIN Subject_Disease sd
        ON s.subject_id = sd.subject_id
    JOIN Disease d
        ON sd.disease_id = d.disease_id
    WHERE d.disease_name = p_disease_name;

END $$


/*============================================================
5. Count Participants in an Experiment
==============================================================*/

CREATE PROCEDURE GetParticipantCount(
    IN p_experiment_id INT
)
BEGIN

    SELECT
        e.experiment_name,
        COUNT(p.subject_id) AS total_participants
    FROM Experiment e
    LEFT JOIN Participation p
        ON e.experiment_id = p.experiment_id
    WHERE e.experiment_id = p_experiment_id
    GROUP BY e.experiment_name;

END $$

DELIMITER ;



/*============================================================
            Testing Stored Procedures
==============================================================*/

CALL GetSubjectDetails(5);

CALL GetResearchersByLab(2);

CALL GetExperimentsByStatus('Running');

CALL GetSubjectsByDisease('Parkinson''s Disease');

CALL GetParticipantCount(1);