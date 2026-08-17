USE gram_panchayat_db;
SHOW TABLES;
SELECT * FROM citizen;
SELECT * FROM certificate_type;
SELECT * FROM certificate_application;
SELECT * FROM panchayat_office;
ALTER TABLE 
certificate_application 
DROP COLUMN certificate_name;
ALTER TABLE panchayat_office
DROP COLUMN office_name;
ALTER TABLE certificate_application ADD Certificate_id INT;
ALTER TABLE certificate_application ADD office_id INT;
UPDATE Certificate_Application
SET certificate_id = 1
WHERE application_id = 1001;

UPDATE Certificate_Application
SET certificate_id = 4
WHERE application_id = 1002;

UPDATE Certificate_Application
SET certificate_id = 5
WHERE application_id = 1003;

UPDATE Certificate_Application
SET certificate_id = 1
WHERE application_id = 1004;

UPDATE Certificate_Application
SET certificate_id = 6
WHERE application_id = 1005;

UPDATE Certificate_Application
SET certificate_id = 2
WHERE application_id = 1006;
UPDATE Certificate_Application
SET office_id = 3
WHERE application_id = 1001;

UPDATE Certificate_Application
SET office_id = 2
WHERE application_id = 1002;

UPDATE Certificate_Application
SET office_id = 2
WHERE application_id = 1003;

UPDATE Certificate_Application
SET office_id = 4
WHERE application_id = 1004;

UPDATE Certificate_Application
SET office_id = 2
WHERE application_id = 1005;

UPDATE Certificate_Application
SET office_id = 3
WHERE application_id = 1006;
ALTER TABLE certificate_application ADD CONSTRAINT fk_citizen FOREIGN KEY (citizen_id)
 REFERENCES citizen(citizen_id); 
ALTER TABLE Certificate_Application ADD CONSTRAINT fk_certificate FOREIGN KEY (certificate_id)
 REFERENCES Certificate_Type(certificate_type_id);
ALTER TABLE Certificate_Application ADD CONSTRAINT fk_office FOREIGN KEY (office_id) 
REFERENCES Panchayat_Office(office_id);
SHOW CREATE TABLE Certificate_Application;
INSERT INTO Certificate_Application
(application_id,citizen_id,certificate_id,office_id,
application_date,purpose,application_status,
fee_paid,reference_number)
VALUES
(1010,999,1,1,'2026-08-01',
'Testing','Submitted',30.00,'GP20260010');
INSERT INTO Certificate_Application
(application_id,citizen_id,certificate_id,office_id,
application_date,purpose,application_status,
fee_paid,reference_number)
VALUES
(1011,101,99,1,'2026-08-01',
'Testing','Submitted',30.00,'GP20260011');
DELETE FROM Citizen
WHERE citizen_id = 101;
DELETE FROM Certificate_Type
WHERE certificate_type_id = 1;
SELECT * FROM citizen;
SELECT * FROM certificate_application;
SELECT full_name FROM citizen ORDER BY full_name ASC;
SELECT DISTINCT village_name FROM citizen;
SELECT DISTINCT certificate_name FROM certificate_type;
SELECT DISTINCT office_name FROM panchayat_office;
SELECT * FROM certificate_application WHERE application_status ='pending';
SELECT * FROM citizen WHERE village_name = 'ramapuram';
SELECT * FROM certificate_application WHERE YEAR(application_date) = 2026;
SELECT * FROM certificate_application ORDER BY application_date DESC;
SELECT * FROM Certificate_Application
 WHERE office_id = (SELECT office_id FROM Panchayat_Office WHERE office_name = 'Nuzvid Panchayat Office');
SELECT c.full_name
FROM Citizen c
JOIN Certificate_Application ca
ON c.citizen_id = ca.citizen_id
JOIN Certificate_Type ct
ON ca.certificate_id = ct.certificate_type_id
WHERE ct.certificate_name = 'Income Certificate';
SELECT c.full_name
FROM Citizen c
JOIN Certificate_Application ca
ON c.citizen_id = ca.citizen_id
JOIN Certificate_Type ct
ON ca.certificate_id = ct.certificate_type_id
WHERE ct.certificate_name = 'Income Certificate'
UNION
SELECT c.full_name
FROM Citizen c
JOIN Certificate_Application ca
ON c.citizen_id = ca.citizen_id
JOIN Certificate_Type ct
ON ca.certificate_id = ct.certificate_type_id
WHERE ct.certificate_name = 'Residence Certificate';
SELECT *
FROM Citizen
WHERE village_name = 'Ramapuram'

UNION

SELECT *
FROM Citizen
WHERE village_name = 'Lakshmipuram';
SELECT citizen_id
FROM Certificate_Application
WHERE certificate_id =
(
SELECT certificate_type_id
FROM Certificate_Type
WHERE certificate_name = 'Income Certificate'
)

INTERSECT

SELECT citizen_id
FROM Certificate_Application
WHERE certificate_id =
(
SELECT certificate_type_id
FROM Certificate_Type
WHERE certificate_name = 'Residence Certificate'
);
SELECT citizen_id
FROM Certificate_Application
WHERE YEAR(application_date) = 2025

INTERSECT

SELECT citizen_id
FROM Certificate_Application
WHERE YEAR(application_date) = 2026;
SELECT citizen_id
FROM Certificate_Application
WHERE certificate_id =
(
SELECT certificate_type_id
FROM Certificate_Type
WHERE certificate_name = 'Income Certificate'
)

EXCEPT

SELECT citizen_id
FROM Certificate_Application
WHERE certificate_id =
(
SELECT certificate_type_id
FROM Certificate_Type
WHERE certificate_name = 'Residence Certificate'
);
SELECT *
FROM Certificate_Application
WHERE YEAR(application_date) = 2026

EXCEPT

SELECT *
FROM Certificate_Application
WHERE YEAR(application_date) = 2025;
INSERT INTO Certificate_Application
(application_id,citizen_id,certificate_id,office_id,application_date,purpose,application_status,fee_paid,reference_number)
VALUES
(1010,999,1,1,'2026-08-01','Testing','Submitted',30,'GP20260010');
DELETE FROM Citizen
WHERE citizen_id = 101;
