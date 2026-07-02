/*============================================================

            Brain Research Management System
                File : 04_Constraints.sql

Description:
This file demonstrates the use of ALTER TABLE commands
to modify existing tables by adding new columns and
constraints. It showcases how database schemas can be
updated while maintaining data integrity.

============================================================*/


/*============================================================
        ADD COLUMN TO RESEARCH LAB
==============================================================*/

ALTER TABLE Research_Lab
ADD website VARCHAR(150);


/*============================================================
        ADD DEFAULT VALUE TO EXPERIMENT STATUS
==============================================================*/

ALTER TABLE Experiment
MODIFY status VARCHAR(30) DEFAULT 'Pending';


/*============================================================
        ADD CHECK CONSTRAINT ON FUNDING
==============================================================*/

ALTER TABLE Experiment
ADD CONSTRAINT chk_funding
CHECK (funding_amount >= 0);


/*============================================================
        ADD CHECK CONSTRAINT ON WEIGHT
==============================================================*/

ALTER TABLE Subject
ADD CONSTRAINT chk_weight
CHECK (weight > 0);


/*============================================================
        ADD CHECK CONSTRAINT ON HEIGHT
==============================================================*/

ALTER TABLE Subject
ADD CONSTRAINT chk_height
CHECK (height > 0);


/*============================================================
        ADD UNIQUE CONSTRAINT ON PHONE
==============================================================*/

ALTER TABLE Researcher
ADD CONSTRAINT uq_phone
UNIQUE(phone);


/*============================================================
        ADD DEFAULT VALUE FOR REGISTRATION DATE
==============================================================*/

ALTER TABLE Subject
MODIFY registration_date DATE DEFAULT (CURRENT_DATE);


/*============================================================
        ADD COLUMN TO BRAIN SCAN
==============================================================*/

ALTER TABLE Brain_Scan
ADD machine_name VARCHAR(100);


/*============================================================
        ADD CHECK CONSTRAINT FOR CONNECTION STRENGTH
==============================================================*/

ALTER TABLE Neural_Connection
ADD CONSTRAINT chk_strength
CHECK(connection_strength BETWEEN 0 AND 1);


/*============================================================
        VERIFY CHANGES
==============================================================*/

DESCRIBE Research_Lab;
DESCRIBE Researcher;
DESCRIBE Experiment;
DESCRIBE Subject;
DESCRIBE Brain_Scan;
DESCRIBE Neural_Connection;
