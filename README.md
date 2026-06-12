# Hospital Operations and Workforce Analytics-SQL-Project.
# 1. Introduction
Healthcare organizations generate large volumes of operational, patient, and workforce data daily. Effectively analyzing this data enables hospital management to improve patient care, optimize resource allocation, increase staff productivity, and enhance overall service delivery. This project leverages SQL to analyze hospital patient records, service performance, staffing schedules, and workforce data to uncover actionable insights that support data-driven decision-making.
# 2. Project Description
This project focuses on analyzing hospital operational data using SQL to evaluate patient demand, service performance, bed utilization, workforce coverage, patient satisfaction, and staff morale. The analysis integrates multiple datasets to provide a comprehensive view of hospital operations and identify opportunities for improving efficiency, capacity management, and patient outcomes.

The project demonstrates SQL skills ranging from basic querying and data aggregation to advanced analytics using joins, subqueries, Common Table Expressions (CTEs), window functions, stored procedures, triggers, and transactions.

# 3. Business Problem
Hospitals face several operational challenges, including:
  
    Increasing patient demand.
    
    Limited bed capacity.
    
    Staff shortages and absenteeism.
    
    Variations in patient satisfaction.
    
    Resource allocation inefficiencies.
    
    Workforce morale and retention concerns.

# 4. Data Description
The project uses four datasets representing patient, service, and workforce information.

Link to the Dataset: https://www.kaggle.com/datasets/jaderz/hospital-beds-management
## 4.1 hospital_patients.csv
Contains individual patient records.

   1. name	 Patient name
  
  2. age 	Patient age
  
  3. arrival_date	 Admission date
  
  4. departure_date	 Discharge date
  
  5. service	  Hospital service/department
  
  6. satisfaction	Patient satisfaction score
## 4.2 hospital_service_weekly.csv
Contains weekly operational metrics by service.

  
  1. week	Week number
  2. month	Month
  3. service	Hospital department
  4. available_beds	Available beds
  5. patients_request	Number of patient requests
  6. patients_admitted	Patients admitted
  7. patients_refused	Patients refused
  8. patient_satisfaction	Average patient satisfaction
  9. staff_morale	Staff morale score
  10 event	Operational event ind
## 4.3 hospital_staff.csv
Contains staff information

  1. staff_id	  Unique staff identifier
  
  2. staff_id    Staff identifier
   
  3. staff_name	 Staff name
   
  4. role	     Staff role
   
  5. service	Assigned department
## 4.4 hospital_staff_schedule.csv
Contains weekly attendance records.

    1. week	Week number
    
    2. staff_id	Staff identifier
    
    3. staff_name	Staff name
    
    4. role	Staff role
    
    5. service	Department
    
    6. present	Attendance status

# 5. Objectives and Research Questions
## 5.1 Project Objectives
      Analyze hospital patient volumes and service demand.
      Evaluate service performance and admission efficiency.
      Measure patient satisfaction across departments.
      Assess workforce coverage and attendance.
      Investigate relationships between staffing and patient outcomes.
      Identify operational bottlenecks and capacity challenges.
## 5.2 Research Questions
  1. How many patients visited the hospital?
  2. Which services receive the most patients?
  3. What is the average age of patients by service?
  4. Which age groups utilize hospital services the most?
  5. What is the average patient length of stay by service?
  6. Which services have the highest patient demand?
  7. Which services admit the most patients?
  8. Which services refuse the most patients?
  9. What is the hospital-wide admission rate?
  10. What is the refusal rate by service?
  11. Which services have the highest patient satisfaction?
  12. Which services perform above the hospital average?
  13. How do services rank based on patient satisfaction?
  14. How many staff members work in each service?
  15. What is the weekly staff attendance rate?
  16. Which services are understaffed?
  17. Does staff attendance impact patient satisfaction?
  18. What are the top three busiest services?
  19. How does patient demand change week-over-week?
  20. How does staff morale affect patient satisfaction?

# 6. Methodology 
# 6.1 Data cleaning
The hospital datasets were cleaned and transformed using Power Query to ensure accuracy, consistency, and reliability before analysis. Data types were validated for all columns, including dates, numerical fields, and text fields, while missing values and duplicate records were identified and handled appropriately. Text fields such as service names, staff roles, and attendance statuses were standardized using functions like Trim, Clean, and Capitalize Each Word to eliminate inconsistencies. Finally, data quality checks were performed to verify record accuracy, validate relationships across datasets, and ensure the cleaned data was ready for SQL analysis, reporting, and dashboard development.
# 6.2 Data Analysis
  1. How many patients visited the hospital?
  2. Which services receive the most patients?
  3. What is the average age of patients by service?
  4. Which age groups utilize hospital services the most?
  5. What is the average patient length of stay by service?
  6. Which services have the highest patient demand?
  7. Which services admit the most patients?
  8. Which services refuse the most patients?
  9. What is the hospital-wide admission rate?
  10. What is the refusal rate by service?
  11. Which services have the highest patient satisfaction?
  12. Which services perform above the hospital average?
  13. How do services rank based on patient satisfaction?
  14. How many staff members work in each service?
  15. What is the weekly staff attendance rate?
  16. Which services are understaffed?
  17. Does staff attendance impact patient satisfaction?
  18. What are the top three busiest services?
  19. How does patient demand change week-over-week?
  20. How does staff morale affect patient satisfaction?
