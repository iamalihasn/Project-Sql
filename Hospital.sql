DROP TABLE IF EXISTS hospital;
CREATE TABLE hospital(
	Hospitals_Name VARCHAR(100),
	Locations VARCHAR(100),
	Department VARCHAR(100),
	Doctors_Count INT,
	Patients_Count INT,
	Admission_Date DATE,
	Discharge_Date DATE,
	Medical_Expenses DECIMAL(10,2)
);




-- 1. Write an SQL query to find the total number of patients across all hospitals.

SELECT SUM(patients_count) AS Total_patient
FROM hospital;

-- 2.Retrieve the average count of doctors available in each hospital.
SELECT Hospitals_name,AVG(Doctors_count) AS avg_doc 
FROM hospital
GROUP BY Hospitals_name;

-- 3.Find the top 3 hospital departments that have the highest number of patients.

SELECT * FROM hospital
ORDER BY patients_count DESC
LIMIT 3;

-- 4.Identify the hospital that recorded the highest medical expenses.
SELECT Hospitals_name,MAX(medical_expenses) AS hieghest_exp
FROM hospital
GROUP BY Hospitals_name
ORDER BY hieghest_exp DESC;


-- 5.Calculate the average medical expenses per day for each hospital.




--6. Count the total number of patients treated in each city.
SELECT Locations,SUM(patients_count) AS each_city_pat
FROM hospital
GROUP BY Locations;


-- 7.Calculate the average number of days patients spend in each department.

SELECT department, AVG(AGE(discharge_date,admission_date)) AS Avg_days
FROM hospital
GROUP BY department;

-- 8.Find the department with the least number of patients.

SELECT department, SUM(patients_count) AS Lowest_patient
FROM hospital
GROUP BY department
ORDER BY Lowest_patient
LIMIT 1;

-- 9.Find the patient with the longest stay by calculating the difference between
-- Discharge Date and Admission Date.
SELECT department,SUM(AGE(discharge_date,admission_date)) AS longest_days
FROM hospital
GROUP BY department
ORDER BY longest_days DESC
LIMIT 1;






