/*============================================================

        Brain Research Management System
            File : 10_Triggers.sql

Description:
This file creates triggers that automatically maintain
an audit log for INSERT, UPDATE, and DELETE operations
performed on the Brain_Scan table.

============================================================*/

DELIMITER $$

/*============================================================
1. Trigger After INSERT
==============================================================*/

CREATE TRIGGER trg_after_scan_insert
AFTER INSERT
ON Brain_Scan
FOR EACH ROW

BEGIN

    INSERT INTO Scan_Log
    (scan_id, action_performed)

    VALUES
    (NEW.scan_id,'INSERT');

END $$


/*============================================================
2. Trigger After UPDATE
==============================================================*/

CREATE TRIGGER trg_after_scan_update
AFTER UPDATE
ON Brain_Scan
FOR EACH ROW

BEGIN

    INSERT INTO Scan_Log
    (scan_id, action_performed)

    VALUES
    (NEW.scan_id,'UPDATE');

END $$


/*============================================================
3. Trigger After DELETE
==============================================================*/

CREATE TRIGGER trg_after_scan_delete
AFTER DELETE
ON Brain_Scan
FOR EACH ROW

BEGIN

    INSERT INTO Scan_Log
    (scan_id, action_performed)

    VALUES
    (OLD.scan_id,'DELETE');

END $$

DELIMITER ;



/*============================================================
                Testing INSERT Trigger
==============================================================*/

INSERT INTO Brain_Scan
(subject_id,
experiment_id,
scan_type,
scan_date,
scan_result,
technician_name,
machine_name)

VALUES
(
1,
1,
'MRI',
'2025-06-10',
'Routine Scan',
'Ajay Patel',
'Siemens Magnetom'
);



/*============================================================
                Testing UPDATE Trigger
==============================================================*/

UPDATE Brain_Scan

SET scan_result='Updated MRI Report'

WHERE scan_id=21;



/*============================================================
                Testing DELETE Trigger
==============================================================*/

DELETE FROM Brain_Scan

WHERE scan_id=21;



/*============================================================
                Display Audit Log
==============================================================*/

SELECT *
FROM Scan_Log;