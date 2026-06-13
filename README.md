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
 
<img width="266" height="61" alt="image" src="https://github.com/user-attachments/assets/bb35f043-6cad-4084-b727-0489cf88d5dd" />
<img width="111" height="71" alt="image" src="https://github.com/user-attachments/assets/4cc1089a-2c2f-4a94-9cb5-e2c147ede500" />

The total count of 1,000 patients indicates that a significant volume of individuals visited the hospital

  2. Which services receive the most patients?

<img width="429" height="119" alt="image" src="https://github.com/user-attachments/assets/9966620f-113a-4c48-bf24-cdb02c14a5d0" />
<img width="308" height="150" alt="image" src="https://github.com/user-attachments/assets/ff66d79b-3eca-4181-86c7-9fadaee91b23" />

The count of 263 patients in emergency, followed closely by 254 in surgery, 242 in general medicine, and 241 in ICU indicates that emergency is the department receiving the most patients, demonstrating that acute care points drive the highest volume of admissions

  3. What is the average age of patients by service?
<img width="373" height="94" alt="image" src="https://github.com/user-attachments/assets/66545021-838c-4566-ab0e-d21943ef6b91" />
<img width="315" height="146" alt="image" src="https://github.com/user-attachments/assets/694f81e7-0761-4142-ab23-e7960a643e6e" />

The average patient age of 46 in general medicine, 46 in surgery, 44 in ICU, and 45 in emergency indicates that a significant portion of patients across all services belong to a similar middle-aged demographic

  4. Which age groups utilize hospital services the most?
<img width="515" height="223" alt="image" src="https://github.com/user-attachments/assets/9b9a0bb0-e6b4-402d-a8c5-707c907560a1" />
<img width="243" height="147" alt="image" src="https://github.com/user-attachments/assets/1424a589-3818-4509-88f1-198c465e1c06" />

The data showing 346 patients in the Seniors category, followed by 268 Adults, 209 Young Adults, and 177 Children in image_7968b5.png indicates that a significant portion of hospital service users are elderly individuals, demonstrating that geriatric care and age-related medical conditions drive the highest volume of utilization

  5. What is the average patient length of stay by service?
  <img width="615" height="96" alt="image" src="https://github.com/user-attachments/assets/dc4c5f15-30fb-48f5-b372-772a9ec4d844" />
  <img width="345" height="147" alt="image" src="https://github.com/user-attachments/assets/c48315b4-0c22-4fce-9902-0e547b4221ff" />

The average length of stay of 7.9 days in surgery, followed by 7.6 days in ICU, 7.2 days in emergency, and 7.0 days in general medicine indicates that surgery patients require the longest recovery times, demonstrating that procedural complexity drives higher bed occupancy across the hospital's clinical services.

  6. Which services have the highest patient demand?
  <img width="409" height="107" alt="image" src="https://github.com/user-attachments/assets/65dccc83-c1bc-41ee-bd39-844f8e55dd03" />
  <img width="316" height="143" alt="image" src="https://github.com/user-attachments/assets/67a135c2-1e26-420a-9b50-f11257017da2" />

The patient demand data of 6,193 requests in emergency, followed by 4,270 in general medicine, 2,241 in surgery, and 789 in ICU  indicates that the emergency department experiences the highest overall patient demand, demonstrating that urgent care intake represents the primary pressure point for hospital resource routing.

  7. Which services admit the most patients?
  <img width="529" height="96" alt="image" src="https://github.com/user-attachments/assets/c14efa83-57f4-4986-bef0-d96afeacd256" />
<img width="364" height="148" alt="image" src="https://github.com/user-attachments/assets/5b6a9de8-09b9-4cb0-b580-7ff01d0c19ea" />

The admission data showing 2,332 patients in general medicine, followed by 1,686 in surgery, 1,185 in emergency, and 648 in ICU  indicates that general medicine admits the highest volume of patients, demonstrating that non-surgical, long-term inpatient care represents the primary destination for hospital bed utilization.

  8. Which services refuse the most patients?
<img width="480" height="100" alt="image" src="https://github.com/user-attachments/assets/02c8ae60-2686-4820-8235-fcb3c7497216" />
<img width="351" height="147" alt="image" src="https://github.com/user-attachments/assets/e39f07e3-5601-4c98-a59d-11a6c96e7885" />

The refusal data showing 5,008 patients in emergency, followed by 1,938 in general medicine, 555 in surgery, and 141 in ICU indicates that the emergency department refuses the most patients, demonstrating that acute care capacity faces the most significant resource and bed constraints within the hospital system.

  9. What is the hospital-wide admission rate?
  <img width="617" height="60" alt="image" src="https://github.com/user-attachments/assets/f84e8af3-8c6f-4888-9890-a46c70d31a02" />
  <img width="167" height="69" alt="image" src="https://github.com/user-attachments/assets/edc6dbc6-bb31-4bd8-b8aa-702abb5085cc" />

The admission rate of 43% in image_de0c7e.png indicates that a significant portion of patients seeking care are formally admitted to the hospital, establishing a key benchmark for evaluating clinical severity and inpatient bed demand.


  10. What is the refusal rate by service?
  <img width="620" height="99" alt="image" src="https://github.com/user-attachments/assets/d465353d-2300-41dd-b31a-44304e73041e" />
  <img width="293" height="144" alt="image" src="https://github.com/user-attachments/assets/9ac3bf73-8635-4ec7-b0b4-dd4893582718" />

The refusal rate data showing 80% in emergency, 45% in general medicine, 24% in surgery, and 17% in ICU in image_de017b.png indicates that the emergency department turns away the highest percentage of individuals, demonstrating that acute care entry points face the most severe misalignment between incoming patient volume and available clinical resource capacity.


  11. Which services have the highest patient satisfaction?
<img width="596" height="98" alt="image" src="https://github.com/user-attachments/assets/cb539c38-68be-4bd3-9352-df1e29edc017" />
<img width="364" height="146" alt="image" src="https://github.com/user-attachments/assets/3c940a9b-d5cb-43ff-88eb-36044074526d" />

The average patient satisfaction scores of 81.62 in ICU, followed by 81.23 in general medicine, 79.27 in surgery, and 77.88 in emergency  indicates that the ICU department achieves the highest levels of patient appreciation, demonstrating that specialized critical care delivery aligns most effectively with expected quality standards
  
  12. Which services perform above the hospital average?
<img width="595" height="203" alt="image" src="https://github.com/user-attachments/assets/a564241b-30a8-4ec6-870a-25b1f1ec4d9b" />
<img width="361" height="90" alt="image" src="https://github.com/user-attachments/assets/f4885a61-f857-4f99-8f92-222120c51422" />

The average patient satisfaction data showing 81.23 for general medicine and 81.62 for ICU  indicates that general_medicine and ICU are the specific departments performing above the hospital-wide average, demonstrating that these two services consistently exceed the baseline satisfaction


  13. How do services rank based on patient satisfaction?
  <img width="732" height="92" alt="image" src="https://github.com/user-attachments/assets/85fa7d0a-eff4-4031-85e3-044f48f1b09c" />
  <img width="453" height="137" alt="image" src="https://github.com/user-attachments/assets/5ea12c2e-2ca1-491f-889b-007dac7ad315" />

the hospital services rank from highest to lowest average patient satisfaction as follows:

          ICU (Rank 1) – 81.62
          
          general_medicine (Rank 2) – 81.23
          
          surgery (Rank 3) – 79.27
          
          emergency (Rank 4) – 77.88

This layout demonstrates that critical care and routine inpatient medicine achieve the highest satisfaction tiers, whereas high-volume admission points like the emergency department lag slightly behind.

  14. How many staff members work in each service?
<img width="337" height="101" alt="image" src="https://github.com/user-attachments/assets/a18e18d8-1277-4e74-a6f3-74ae73f528b3" />
<img width="291" height="143" alt="image" src="https://github.com/user-attachments/assets/057c61d3-09b0-4ccd-8faa-bfc9285cc92e" />

The distribution of total staff members across the hospital services is as follows:

        Emergency: 2,028 staff members
        
        ICU: 1,768 staff members
        
        General Medicine: 1,456 staff members
        
        Surgery: 1,300 staff members

  15. What is the weekly staff attendance rate?
  <img width="780" height="97" alt="image" src="https://github.com/user-attachments/assets/58168fe0-ae20-413f-9a24-eb971a69ea5d" />
  <img width="234" height="189" alt="image" src="https://github.com/user-attachments/assets/4f5261b2-5689-4e80-a96f-587842bb5038" />

When accounting for the 35 weeks with active tracking records, the hospital maintains a robust average weekly staff attendance rate of 88.60% (59.63% across all 52 weeks)

  16. Which services are understaffed?
  <img width="628" height="198" alt="image" src="https://github.com/user-attachments/assets/6a46447f-8ad4-4243-a3ce-8b1083d5ac63" />
  <img width="502" height="144" alt="image" src="https://github.com/user-attachments/assets/f26768ac-6945-4bf2-b3ac-9eef8604d569" />


All four hospital services face staffing shortages, with the highest absolute shortages occurring in the high-volume care departments. The services rank by their workforce deficits as follows:

    Emergency: Short 803 staff members (1,225 present vs. 2,028 scheduled)
    
    ICU: Short 705 staff members (1,063 present vs. 1,768 scheduled)
    
    General Medicine: Short 597 staff members (859 present vs. 1,456 scheduled)
    
    Surgery: Short 517 staff members (783 present vs. 1,300 scheduled)

Proportionally, every single department is operating with roughly 40% of its scheduled workforce missing.


  17. Does staff attendance impact patient satisfaction?
  <img width="787" height="327" alt="image" src="https://github.com/user-attachments/assets/bff1452b-386f-4ca2-aaf5-36995ed73c39" />
<img width="522" height="193" alt="image" src="https://github.com/user-attachments/assets/20b26272-3701-4776-9f9d-3b38af6503aa" />

There is a clear positive correlation across all hospital departments showing that higher staff attendance directly drives increased patient satisfaction, with the Emergency department poised to benefit the most from improved attendance rates.

  18. What are the top three busiest services?
  <img width="624" height="213" alt="image" src="https://github.com/user-attachments/assets/918242ca-4557-4908-9bd8-b50b093872cd" />
  <img width="310" height="121" alt="image" src="https://github.com/user-attachments/assets/26e8c85f-540f-4f70-afda-9660c44a8760" />

  The top 3 busiest hospital services are emergency with 6,193 patients, general_medicine with 4,270 patients, and surgery with 2,241 patients.


  19. How does patient demand change week-over-week?
<img width="836" height="139" alt="image" src="https://github.com/user-attachments/assets/90ea2fec-ca15-45f5-82dd-ff6c150b509d" />
<img width="543" height="187" alt="image" src="https://github.com/user-attachments/assets/90dbd1e0-f2ba-4fd9-bb65-0c54c71f3d8e" />

Patient demand starts high and experiences major, isolated spikes—most notably in weeks 12 and 51—before stabilizing into smaller, flatter fluctuations during the middle of the year

  20. How does staff morale affect patient satisfaction?
<img width="527" height="119" alt="image" src="https://github.com/user-attachments/assets/753db875-c56b-41bf-bb53-799cb49ca08e" />
<img width="413" height="153" alt="image" src="https://github.com/user-attachments/assets/9fe10610-9938-4810-b136-8d918395437e" />

the data reveals a surprising inverse relationship between staff metrics and patient outlook across the hospital departments. Specifically, the ICU achieves the highest patient satisfaction score (81.62) despite suffering from the lowest staff morale (70.98), whereas the Emergency department experiences the exact opposite dynamic with the highest morale (73.56) but the lowest patient satisfaction (77.88).

# 7. Findings

1. A total of 1,000 patients visited the hospital, indicating a substantial volume of healthcare service utilization.
2. The Emergency Department received the highest number of patients (263), making it the busiest service area in terms of patient visits.
3. The average patient age across all services ranged between 44 and 46 years, showing that hospital services are primarily utilized by middle-aged adults.
4. Senior citizens (346 patients) represented the largest age group utilizing hospital services, highlighting the growing demand for geriatric care.
5. Surgery recorded the longest average length of stay (7.9 days), suggesting greater recovery and resource requirements compared to other departments.
6. The Emergency Department experienced the highest patient demand with 6,193 requests, making it the primary pressure point for hospital operations.
7. General Medicine admitted the highest number of patients (2,332), indicating significant inpatient care utilization.
8. The Emergency Department also recorded the highest number of patient refusals (5,008), reflecting severe capacity constraints and resource limitations.
9. The hospital achieved an overall admission rate of 43%, meaning less than half of patient requests resulted in admission.
10. The Emergency Department's refusal rate of 80% was substantially higher than all other services, demonstrating a critical mismatch between demand and available capacity.
11. ICU achieved the highest patient satisfaction score (81.62), followed closely by General Medicine (81.23), indicating strong patient experiences in these departments.
12. Only ICU and General Medicine performed above the hospital-wide average patient satisfaction score.
13. Patient satisfaction rankings were: ICU (1st), General Medicine (2nd), Surgery (3rd), and Emergency (4th).
14. Staffing levels were highest in the Emergency Department (2,028 staff), followed by ICU (1,768), General Medicine (1,456), and Surgery (1,300).
15. The hospital maintained a strong average weekly staff attendance rate of 88.6% during active reporting weeks.
16. All departments experienced staffing shortages, with the largest deficit occurring in the Emergency Department, which was short by 803 staff members.
17. Higher staff attendance was associated with improved patient satisfaction, suggesting that workforce availability positively influences service quality.
18. The three busiest services based on patient demand were Emergency (6,193), General Medicine (4,270), and Surgery (2,241).
19. Patient demand fluctuated throughout the year, with notable spikes occurring during Weeks 12 and 51, indicating periods of unusually high service pressure.
20. Staff morale and patient satisfaction did not show a direct positive relationship, as ICU achieved the highest patient satisfaction despite having the lowest staff morale, while Emergency reported the highest morale but the lowest patient satisfaction.

# 8. Recommendations

1. Expand Emergency Department Capacity – Increase bed availability, staffing, and resources in the Emergency Department to address the extremely high patient demand and 80% refusal rate.
2. Address Staffing Shortages – Recruit and retain additional healthcare workers, particularly in Emergency and ICU services, to reduce workforce gaps and maintain service quality.
3. Improve Patient Flow Management – Streamline admission, triage, and discharge processes to reduce waiting times, improve efficiency, and enhance patient satisfaction.
4. Prepare for Peak Demand Periods – Develop contingency staffing and resource allocation plans for high-demand weeks to prevent overcrowding and service disruptions.
5. Leverage High-Performing Departments – Identify and replicate the patient care practices used in ICU and General Medicine, which achieved the highest satisfaction scores.
6. Strengthen Geriatric Care Services – Allocate more resources and specialized programs for senior patients, who represent the largest proportion of hospital service users.
7. Enhance Staff Attendance and Workforce Planning – Implement scheduling optimization and employee wellness initiatives to maintain high attendance levels and improve patient outcomes.
8. Monitor Key Performance Metrics Continuously – Use dashboards to track patient demand, admissions, refusals, bed utilization, staffing levels, and patient satisfaction in real time.
9. Investigate Drivers of Patient Satisfaction – Conduct further analysis of patient feedback, service delivery processes, and staff performance to improve satisfaction in lower-performing departments, particularly Emergency services.


