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
  2. 
<img width="266" height="61" alt="image" src="https://github.com/user-attachments/assets/bb35f043-6cad-4084-b727-0489cf88d5dd" />
<img width="111" height="71" alt="image" src="https://github.com/user-attachments/assets/4cc1089a-2c2f-4a94-9cb5-e2c147ede500" />

The total count of 1,000 patients indicates that a significant volume of individuals visited the hospital

  2. Which services receive the most patients?

<img width="429" height="119" alt="image" src="https://github.com/user-attachments/assets/9966620f-113a-4c48-bf24-cdb02c14a5d0" />
<img width="308" height="150" alt="image" src="https://github.com/user-attachments/assets/ff66d79b-3eca-4181-86c7-9fadaee91b23" />

The count of 263 patients in emergency, followed closely by 254 in surgery, 242 in general medicine, and 241 in ICU indicates that emergency is the department receiving the most patients, demonstrating that acute care points drive the highest volume of admissions

  3. What is the average age of patients by service?
    
  5. Which age groups utilize hospital services the most?
  6. What is the average patient length of stay by service?
  7. Which services have the highest patient demand?
  8. Which services admit the most patients?
  9. Which services refuse the most patients?
  10. What is the hospital-wide admission rate?
  11. What is the refusal rate by service?
  12. Which services have the highest patient satisfaction?
  13. Which services perform above the hospital average?
  14. How do services rank based on patient satisfaction?
  15. How many staff members work in each service?
  16. What is the weekly staff attendance rate?
  17. Which services are understaffed?
  18. Does staff attendance impact patient satisfaction?
  19. What are the top three busiest services?
  20. How does patient demand change week-over-week?
  21. How does staff morale affect patient satisfaction?

# 6. Methodology 
## 6.1 Data cleaning
Before conducting analysis, the hospital datasets were cleaned and transformed using Power Query to ensure data quality, consistency, and reliability. The data cleaning process focused on identifying and correcting missing values, duplicates, inconsistent formats, and data quality issues that could affect analytical results.
## 6.2 Explaratory data analysis
### 6.2.1 Total Patients
<img width="316" height="89" alt="image" src="https://github.com/user-attachments/assets/5e1a16f5-1c5d-489f-a77b-93f3a5dbb1db" />
<img width="159" height="71" alt="image" src="https://github.com/user-attachments/assets/b33b105e-2d5c-450a-a546-11023b11d344" />

The processing of a total of 1,000 patients indicates that a significant volume of individuals have utilized hospital services
### 6.2.2 Patients by service
<img width="354" height="107" alt="image" src="https://github.com/user-attachments/assets/5cc2d4d9-debc-4784-a0c8-61905cddf4bd" />
<img width="307" height="147" alt="image" src="https://github.com/user-attachments/assets/24f507cd-695b-4b3d-8b58-04e6e25e0523" />

The data showing 263 patients in emergency, 254 in surgery, 242 in general medicine, and 241 in ICU indicates that a significant portion of patients across the dataset are distributed relatively evenly among these core departments, demonstrating balanced demand across the hospital's primary services.
### 6.2.3 Average patients age
<img width="457" height="60" alt="image" src="https://github.com/user-attachments/assets/2e5c6a5c-0724-4256-82ad-37aab84cb02a" />
<img width="130" height="77" alt="image" src="https://github.com/user-attachments/assets/2ce01d86-cd77-48b2-85af-6ad58c339c8b" />

The average patient age of 45.34 years indicates that the hospital primarily serves a middle-aged demographic, highlighting a need to align clinical resources and specialized care protocols with the medical requirements of this specific age group.
### 6.2.4 Satisfaction distribution
<img width="264" height="112" alt="image" src="https://github.com/user-attachments/assets/254a72cf-ad49-4a96-a5fd-0e6bd3ac360e" />
<img width="235" height="189" alt="image" src="https://github.com/user-attachments/assets/970c554c-42db-488b-a47a-5d9f0d3351b9" />

The satisfaction score distribution across these 40 patient records indicates that a significant portion of surveyed individuals reported high levels of appreciation for their care, highlighting strong operational performance while establishing a clear baseline for tracking overall patient experience.

# 6.3 Data Analysis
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
