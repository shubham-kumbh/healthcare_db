create database healthcare_db;
use healthcare_db;
describe table ocd_patient;
select * from ocd_patient;

-- 1. count of patients by gender and their avg obs score
select
count(`Patient ID`) as Patient_couont,
round(Avg(`Y-BOCS Score (Obsessions)`), 2) as avg_obs_score
from ocd_patient
group by gender;

-- 2. from 1 above calculate the patient_count percentage
WITH gender_count AS
(
    SELECT
        gender,
        COUNT(`Patient ID`) AS patient_count,
        ROUND(AVG(`Y-BOCS Score (Obsessions)`), 2) AS avg_obs_score
    FROM ocd_patient
    GROUP BY gender
),

total AS
(
    SELECT
        SUM(patient_count) AS total_count
    FROM gender_count
)

SELECT
    g.gender,
    g.patient_count,
    g.avg_obs_score,
    ROUND((g.patient_count * 100.0) / t.total_count, 2) AS percentage
FROM gender_count g
CROSS JOIN total t;

-- 3. Count of patient MoM
SET SQL_SAFE_UPDATES = 0;

SHOW COLUMNS FROM ocd_patient
LIKE 'OCD Diagnosis Date';

ALTER TABLE ocd_patient
MODIFY COLUMN `OCD Diagnosis Date` DATE;

select
      date_format(`OCD Diagnosis Date`, '%Y %m - 01 00:00:00') as month,
      count(`Patient ID`) as patient_count
from ocd_patient
group by month
order by month;

-- 4. the most comman obs type and its avg obs score 

select
  `Obsession Type` , 
  count(`Patient ID`) as patient_count,
  round(AVG(`Y-BOCS Score (Obsessions)`),2) as avg_obs_score
from ocd_patient
group by 1
order by 2 desc
limit 1;

-- 5. the most common comp type and its avg comp score
select
  `Compulsion Type` , 
  count(`Patient ID`) as patient_count,
  round(AVG(`Y-BOCS Score (Compulsions)`),2) as avg_comp_score
from ocd_patient
group by 1
order by 2 desc
limit 2;