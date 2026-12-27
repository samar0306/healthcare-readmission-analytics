-- Healthcare readmission analytics — SQL practice (basic)
-- Dataset: 101,766 diabetic patient encounters (UCI Diabetes 130-US Hospitals)
-- Table: diabetic_data(encounter_id, patient_nbr, admission_type_id,
--   discharge_disposition_id, time_in_hospital, num_medications, readmitted)
-- readmitted is '<30', '>30' or 'NO'.

-- For each admission_type_id, show total encounters and average
-- time_in_hospital. Show only admission types with more than 1,000 encounters.
SELECT admission_type_id,
       COUNT(encounter_id) AS num,
       ROUND(AVG(time_in_hospital), 1) AS average_time
FROM diabetic_data
GROUP BY admission_type_id
HAVING COUNT(encounter_id) > 1000;

-- Show the 10 encounters with the highest num_medications.
-- Show encounter_id, patient_nbr, num_medications, and readmitted.
SELECT encounter_id, patient_nbr, num_medications, readmitted
FROM diabetic_data
ORDER BY num_medications DESC
LIMIT 10;

-- For each readmitted value, how many encounters are there?
SELECT readmitted, COUNT(encounter_id) AS num
FROM diabetic_data
GROUP BY readmitted;

-- Find the number of unique patients in diabetic_data.
SELECT COUNT(DISTINCT patient_nbr) AS unique_patients
FROM diabetic_data;
