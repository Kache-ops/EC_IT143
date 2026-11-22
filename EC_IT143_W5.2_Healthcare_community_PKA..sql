/*****************************************************************************************************************
NAME: Hospital Management Dataset
PURPOSE: How to translate My Healthcare Community dataset questions into SQL statements?...

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     05/23/2022   JJAUSSI       1. Built this script for EC IT440


RUNTIME: 
1s

NOTES: 
This is where find answers to the questions I and other students created about My Health Care Community data sets...
 
******************************************************************************************************************/

/* Q1: Which disease categories generate the highest total billing revenue and account for the most patient encounters? 
       Please include the disease category, total billed revenue, average billing amount, and encounter count to help identify 
       the most resource-intensive health conditions.
       
   Author: Rhodrick Chisakasa */

 SELECT
       Clinical_details.disease_category,
       SUM(Hospital_billing.gross_total_amount) AS total_billed_revenue,
       AVG(Hospital_billing.gross_total_amount) AS average_billing_amount,
       COUNT(DISTINCT Clinical_details.encounter_id) AS encounter_count
FROM Clinical_Details
INNER JOIN Hospital_Billing
    ON Clinical_details.encounter_id = Hospital_billing.encounter_id
GROUP BY Clinical_details.disease_category
ORDER BY total_billed_revenue DESC;


/* Q2: Which patients have had the highest number of hospital visits? Please include the patient identifier, 
       visit count, and any associated billing totals.

Author: Me */

SELECT TOP 10
       Patients.patient_id,
       COUNT(Visits_encounters.encounter_id) AS visit_count,
       SUM(Hospital_billing.gross_total_amount) AS total_billing
FROM Patients
    INNER JOIN Visits_Encounters
        ON Patients.patient_id = Visits_encounters.patient_id
    INNER JOIN Hospital_Billing
        ON Patients.patient_id = Hospital_billing.patient_id
GROUP BY
       Patients.patient_id
ORDER BY
       visit_count DESC;


/* Q3: Which medications are prescribed most frequently across all patient encounters? 
       Please include the medication name, prescription count, and number of unique patients receiving the medication..
       
   Author: Me */

SELECT TOP 10
       drug_name,
       COUNT(pharmacy_order_id) AS prescription_count,
       COUNT(DISTINCT patient_id) AS unique_patients
FROM Pharmacy_Prescriptions
GROUP BY drug_name
ORDER BY prescription_count DESC;



/* Q4: Which diagnoses appear most frequently in the clinical records? Please include the diagnosis, 
       number of encounters, and associated patient count to help identify common health concerns.
       
   Author: Me */

SELECT TOP 10
       primary_diagnosis_name,
       COUNT(encounter_id) AS encounter_count,
       COUNT(DISTINCT patient_id) AS patient_count
FROM Clinical_Details
GROUP BY primary_diagnosis_name
ORDER BY encounter_count DESC;


