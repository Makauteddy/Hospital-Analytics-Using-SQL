# 1. Exploratory Data Analysis
	#1.1 Total patients
	
	SELECT COUNT(*) AS Total_patients
	FROM patients;
	
	#1.2 Patients by service
	
	SELECT  service, 
			COUNT(*) AS Total_patients
	FROM patients
	GROUP BY service
	ORDER BY COUNT(*) DESC;

	#1.3 Average patients age
	
	SELECT ROUND(AVG(age),2) AS AVG_Age
	FROM patients;

	#1.4 Satisfaction Distribution
	
	SELECT satisfaction,
		   COUNT(*) AS Patients
	FROM patients
	GROUP BY satisfaction
	ORDER BY COUNT(*) DESC;

#2. Answering the Questions
	#2.1 How many patients visited the hospital?

	SELECT COUNT(*) AS Total
	FROM patients;

	#2.2 Which services receive most patients?

	SELECT service,
			COUNT(*) AS Total_patients
	FROM patients
	GROUP BY service
	ORDER BY COUNT(*) DESC;

	#2.3 What is the average age of patients by service?

	SELECT service,
			ROUND(AVG(age),0) AS Average_age
	FROM patients
	GROUP BY service; 

	#2.4 Which age groups use hospital services most?

	SELECT 
			CASE 
				WHEN age <17 THEN 'Children'
				WHEN age BETWEEN 18 AND 35 THEN 'Young_adults'
				WHEN age  BETWEEN 36 AND 60 THEN 'Adults'
				ELSE 'Seniors'
				END AS Age_group,
			COUNT(*) AS Total_patients
	FROM patients
	GROUP BY Age_group
	ORDER BY COUNT(*) DESC;

	#2.5 What is the average patient length of stay by service?

	SELECT service,
			ROUND(AVG(departure_date - arrival_date),1)AS Avg_length_of_stay
	FROM patients
	GROUP BY service
	ORDER BY Avg_length_of_stay;

	#2.6 Which services have the highest patient demand?
	
	SELECT service,
			SUM(patients_request) AS Patient_Demand
	FROM services_weekly
	GROUP BY service
	ORDER BY Patient_Demand DESC;

	#2.7 Which services admit the most patients?

	SELECT service,
			SUM(patients_admitted) AS Total_Patients_Admitted
	FROM services_weekly
	GROUP BY service
	ORDER BY Total_Patients_Admitted DESC;

	#2.8 Which services refuse most patients?

	SELECT service,
			SUM(patients_refused) AS Total_Patients_refusal
	FROM services_weekly
	GROUP BY service
	ORDER BY Total_Patients_refusal DESC;

	#2.9 What is the hospital-wide admission rate?

	SELECT
		(SUM(patients_admitted)*100/SUM(patients_request)) AS Admission_rate
	FROM services_weekly;

	#2.10 What is the refusal rate by service?

	SELECT service,
			(SUM(patients_refused)*100/SUM(patients_request)) AS Refusal_rate
	FROM services_weekly
	GROUP BY service
	ORDER BY Refusal_rate DESC;

	#2.11 Which services have the highest patient satisfaction?

	SELECT service,
			ROUND(AVG(patient_satisfaction),2) AS AVG_patient_satisfaction
	FROM services_weekly
	GROUP BY service
	ORDER BY AVG_patient_satisfaction DESC;

	#2.12 Which services perform above the hospital average?

	SELECT service,
		ROUND(AVG(patient_satisfaction),2) AS AVG_patient_satisfaction

	FROM services_weekly
	GROUP BY service
	HAVING ROUND(AVG(patient_satisfaction),2) > 
	(
			SELECT ROUND(AVG(patient_satisfaction),2)
			FROM services_weekly
	);

	#2.13 Rank services based on patient satisfaction?

	SELECT service,
			ROUND(AVG(patient_satisfaction),2) AS AVG_patient_satisfactio,
			RANK() OVER (ORDER BY ROUND(AVG(patient_satisfaction),2) DESC) AS service_rank
	FROM services_weekly
	GROUP BY service;

	#2.14 How many staff members work in each service?

	SELECT service,
			COUNT(staff_id)  AS Total_Staff
	FROM staff_schedule
	GROUP BY service
	ORDER BY  Total_Staff DESC;

	#2.15 What is the weekly staff attendance rate?
	SELECT week,
			ROUND(SUM(CASE
						WHEN present = 1 THEN 1 ELSE  0 END)*100/ COUNT(*),2) AS attendance_rate
	FROM staff_schedule
	GROUP BY week;

	#2.16 Which sservices are understaffed?

	SELECT service,
			COUNT(*) AS Scheduled_staff,
			SUM(CASE
						WHEN present = 1 THEN 1 ELSE  0 END) AS present_staff,
				
				COUNT(*) -  SUM(CASE
						WHEN present = 1 THEN 1 ELSE  0 END) AS Staff_gap
	FROM Staff_schedule
	GROUP BY service
	ORDER BY Staff_gap DESC;

	#2.17 Does staff attendance impact patient satisfaction?

	WITH staffing AS
	(
	SELECT week,
			service,
			ROUND(SUM(CASE WHEN present = 1 THEN 1 ELSE 0 END)*100/COUNT(*),2) AS attendance_rate
	FROM Staff_schedule
	GROUP BY week, service
	)
	SELECT s.week,
			s.service,
			s.attendance_rate,
			sw.patient_satisfaction
	FROM staffing s
	JOIN services_weekly sw
	ON s.week = sw.week
	and s.service = sw.service
	ORDER BY attendance_rate DESC;

	#2.18 What are the top 3 busiest services?
	
	SELECT service,
			total_demand
	FROM 
	(
		SELECT service,
		SUM(patients_request) AS total_demand,
		ROW_NUMBER() OVER(ORDER BY SUM(patients_request) DESC) AS row_num
		FROM services_weekly
		GROUP BY service
	)
	WHERE row_num <=3

	#2.19 How does patient demand change week-over-week?
	
	SELECT week,
			SUM(patients_request) AS Current_Week_Demand,
			LAG(SUM(patients_request)) OVER(ORDER BY week) AS Previous_Week_Demand,
			SUM(patients_request)- LAG(SUM(patients_request)) OVER(ORDER BY week) AS Demand_change
	FROM services_weekly
	GROUP BY week
	ORDER BY week;

	#2.20 How does staff morale affect patient satisfaction?

	SELECT service, 
			ROUND(AVG(staff_morale),2) AS Avg_morale,
			ROUND(AVG(patient_satisfaction),2) AS Avg_satisfaction
	FROM services_weekly
	GROUP BY service
	ORDER BY Avg_morale DESC;

	#2.21 Bed utilization rate?
	
	SELECT service,
			ROUND(SUM(patients_admitted)*100/ SUM(available_beds),2) AS Bed_Utilization_Rate
	FROM services_weekly
	GROUP BY service
	ORDER BY Bed_Utilization_Rate DESC;