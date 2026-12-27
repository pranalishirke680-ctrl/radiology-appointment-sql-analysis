--Radiology Appointment SQL Analysis
--CT, MRI and X-ray appointment no-shows
CREATE TABLE appointments (
  Patient_ID INT,
  Department TEXT,
  Appointment_Status TEXT
  );
INSERT INTO appointments VALUES
(1,'CT','Attended'),
(2,'CT','No-show'),
(3,'MRI','Attended'),
(4,'MRI','Attended'),
(5,'MRI','No-show'),
(6,'X-ray','Attended'),
(7,'X-ray','Attended'),
(8,'CT','Attended'),
(9,'MRI','No-show'),
(10,'X-ray','No-show');
--Query 1: Total by status
SELECT Appointment_Status, COUNT(*) AS Total_patients
FROM appointments 
GROUP by Appointment_status;

--Query 2:Total by department
SELECT Department, COUNT(*) AS Total
FROM appointments
GROUP BY Department;

--Query 3-Department and status wise total
SELECT Department, Appointment_Status, COUNT(*) AS Total
FROM appointments
GROUP BY Department, Appointment_Status;

--Query 4-No-show percentage 
SELECT * FROM appointments
WHERE Appointment_Status ='No-show';

--Query 5-No-show percentage 
SELECT
     COUNT(*) AS Total_Patients,
     SUM(CASE WHEN Appointment_Status='No-show' THEN 1 else 0 END ) AS NoShow_Patients,
     SUM(CASE WHEN Appointment_Status='No-show' THEN 1 else 0 END ) *100.0/COUNT(*) AS NoShow_Percentage
FROM appointments

-- Result : Total 10, Attended 6, No-show 4, No-show 40%
