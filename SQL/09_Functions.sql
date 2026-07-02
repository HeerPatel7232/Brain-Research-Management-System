/*============================================================

        Brain Research Management System
            File : 09_Functions.sql

Description:
This file contains user-defined functions used for
calculations and classifications within the Brain
Research Management System.

============================================================*/

DELIMITER $$

/*============================================================
1. Calculate BMI
==============================================================*/

CREATE FUNCTION CalculateBMI(
    p_height DECIMAL(5,2),
    p_weight DECIMAL(5,2)
)
RETURNS DECIMAL(5,2)

DETERMINISTIC

BEGIN

    RETURN ROUND(p_weight / POWER(p_height / 100, 2), 2);

END $$


/*============================================================
2. Classify Subject Age
==============================================================*/

CREATE FUNCTION AgeCategory(
    p_age INT
)
RETURNS VARCHAR(20)

DETERMINISTIC

BEGIN

    DECLARE category VARCHAR(20);

    IF p_age < 25 THEN
        SET category = 'Young';

    ELSEIF p_age <= 35 THEN
        SET category = 'Adult';

    ELSE
        SET category = 'Senior';
    END IF;

    RETURN category;

END $$


/*============================================================
3. Funding Category
==============================================================*/

CREATE FUNCTION FundingCategory(
    p_amount DECIMAL(12,2)
)
RETURNS VARCHAR(20)

DETERMINISTIC

BEGIN

    DECLARE level_name VARCHAR(20);

    IF p_amount >= 1000000 THEN
        SET level_name = 'High';

    ELSEIF p_amount >= 700000 THEN
        SET level_name = 'Medium';

    ELSE
        SET level_name = 'Low';
    END IF;

    RETURN level_name;

END $$


/*============================================================
4. Neurological Score Classification
==============================================================*/

CREATE FUNCTION ScoreCategory(
    p_score DECIMAL(5,2)
)
RETURNS VARCHAR(20)

DETERMINISTIC

BEGIN

    DECLARE result VARCHAR(20);

    IF p_score >= 8.5 THEN
        SET result = 'Excellent';

    ELSEIF p_score >= 7 THEN
        SET result = 'Normal';

    ELSE
        SET result = 'Critical';
    END IF;

    RETURN result;

END $$


/*============================================================
5. Disease Severity Category
==============================================================*/

CREATE FUNCTION SeverityLevel(
    p_severity VARCHAR(20)
)
RETURNS VARCHAR(30)

DETERMINISTIC

BEGIN

    IF p_severity='Critical' THEN
        RETURN 'Immediate Attention';

    ELSEIF p_severity='High' THEN
        RETURN 'Monitor Closely';

    ELSE
        RETURN 'Routine Monitoring';

    END IF;

END $$

DELIMITER ;



/*============================================================
            Testing Functions
==============================================================*/

SELECT
CalculateBMI(170,70) AS BMI;

SELECT
AgeCategory(28) AS Age_Group;

SELECT
FundingCategory(1250000) AS Funding_Level;

SELECT
ScoreCategory(8.9) AS Score_Status;

SELECT
SeverityLevel('Critical') AS Disease_Status;



/*============================================================
Using Functions with Tables
==============================================================*/

SELECT
subject_id,
CONCAT(first_name,' ',last_name) AS Subject_Name,
AgeCategory(age) AS Age_Group
FROM Subject;


SELECT
experiment_name,
funding_amount,
FundingCategory(funding_amount) AS Funding_Level
FROM Experiment;


SELECT
subject_id,
neurological_score,
ScoreCategory(neurological_score) AS Score_Category
FROM Pre_Scan_Test;


SELECT
subject_id,
CONCAT(first_name,' ',last_name) AS Subject_Name,
ROUND(CalculateBMI(height,weight),2) AS BMI
FROM Subject;