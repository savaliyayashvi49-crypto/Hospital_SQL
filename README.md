# Hospital_SQL

🏥 Hospital Management System — MySQL Project
A Complete Database Project for Hospitals: Patients, Doctors, Appointments, Medical Records & Billing — Built in Pure MySQL

University: GTU | Course: B.Tech Computer Engineering
Subject: Database Management System (DBMS)
Project Type: PBL / Lab Project
Database: MySQL 8.0
Tool: VS Code + Database Client / MySQL Workbench
Author: Yasvi Savaliya
Version: 2.0 — Pure Code, No Connection Code
Status: ✅ Tested | ✅ Error-Free | ✅ Viva Ready

📑 Table of Contents
About This Project
Why This Project Is Unique
Real-World Problem It Solves
Features
System Architecture
Database Design & ER Diagram
Tables Explained One by One
Relationships: Primary Key & Foreign Key
Project Structure / Files
How to Install & Run — Step by Step
Sample Data Used in This Project
All 12 Tasks — Complete Explanation
Important Queries With Output Meaning
Advanced Concepts Used
How to Test That Everything Works
Common Errors & How I Fixed Them
Future Improvements
Viva Questions & Answers — Top 30
Conclusion
1. About This Project
In every hospital, hundreds of patients come daily. The receptionist writes names in a register. Doctors forget who came yesterday. Bills are calculated on paper. Medical history is lost when a patient loses a paper file.

This project solves all of that with one database.

The Hospital Management System is a MySQL database that stores:

Who is the patient?
Which doctor treated them?
When was the appointment?
What was the diagnosis?
What medicine was given?
How long did the patient stay?
How much was the bill? Was it paid or pending?
With a few SQL queries, the hospital can answer any question in seconds — for example: “Which doctor treated the most patients this month?” or “Which patient spent the most money?” or “Which patients never came back after one year?”

This project is not a copy-paste project. It is designed task by task exactly as per the college PDF — from basic CRUD to advanced Window Functions and CASE expressions.

2. Why This Project Is Unique
Most students submit only 4–5 tables with simple SELECT queries. This project is different in 7 ways:

Point	Normal Project	This Project
1. Tables	3–4 tables	7 fully linked tables
2. Junction Table	Missing	Doctor_Department — Many-to-Many relationship
3. Date Logic	No dates	Admission / Discharge / Stay Duration with DATEDIFF
4. Money Logic	No billing	Full Billing + Cumulative Revenue
5. Advanced SQL	Only WHERE	Window Functions + RANK() + CASE + Subqueries
6. Real Errors Fixed	Copied code	FULL OUTER JOIN + SUM(SUM()) errors fixed for MySQL
7. Re-runnable	Fails on 2nd run	DROP TABLE IF EXISTS — runs again and again without error
Unique Idea in This Project:

A doctor can work in more than one department, and one department can have many doctors. This is a true Many-to-Many relationship, handled by a separate table — something most college projects miss.

Another unique idea:

Patient Risk Level is not stored — it is calculated live from medical records using CASE. If a patient gets more records, their risk level automatically becomes High. This is real smart-database thinking.

3. Real-World Problem It Solves
Problem 1: Lost Patient History
A patient comes after 6 months. The doctor asks, “What medicine did I give you last time?” The patient forgot.
Solution: Medical_Records stores every visit with diagnosis + prescription + date.

Problem 2: Doctor Overload
One doctor has 50 patients, another has only 5. The hospital does not know.
Solution: GROUP BY + COUNT + RANK() shows which doctor treated the most patients.

Problem 3: Unpaid Bills
Many patients leave without paying. No one tracks pending bills.
Solution: Billing.payment_status = 'Pending' shows all unpaid bills in one query.

Problem 4: Patients Who Never Return
Hospital wants to call old patients for a health camp, but does not know who stopped coming.
Solution: NOT IN (Subquery) finds patients with no appointment in the last 1 year.

Problem 5: Hospital Stay Cost
How many days did a patient stay? No one calculates it.
Solution: DATEDIFF(discharge_date, admission_date) gives stay days automatically.

4. Features
For Patients
 New patient registration
 Patient search by name, phone, or ID
 Full medical history in one query
 Risk level: Low / Medium / High — calculated automatically
 Patients with no phone number shown as “Not Available” using COALESCE
For Doctors
 Doctor registration with specialization
 Doctor category: Junior / Mid-Level / Senior — based on experience
 Doctor ranking by number of patients treated
 Doctor linked to one or more departments
 Doctors who charge more than ₹1000 — filter query
For Appointments
 Book appointment: Patient + Doctor + Date + Status
 Status: Scheduled / Completed / Cancelled
 Visits per month report
 Running total of appointments day by day
 Appointments with no payment — RIGHT JOIN
For Medical Records
 Diagnosis + Prescription + Treatment Date
 Admission Date + Discharge Date
 Stay duration in days
 Date formatted as DD-MM-YYYY
For Billing
 Invoice linked to Patient + Appointment
 Total revenue, monthly revenue, cumulative revenue
 Payment status: Paid / Pending / Cancelled
 Top 5 highest-paying patients
 Total revenue per department
5. System Architecture
        ┌──────────────────┐
        │   USER / ADMIN   │
        │  (VS Code /      │
        │  MySQL Workbench)│
        └────────┬─────────┘
                 │ SQL Queries
                 ▼
        ┌──────────────────┐
        │   MySQL Server   │
        │  localhost:3306  │
        │  Database:       │
        │  hospital_       │
        │  management_     │
        │  system          │
        └────────┬─────────┘
                 │
        ┌────────┴─────────────────────────┐
        │  7 TABLES                         │
        │  Patients • Doctors • Departments │
        │  Doctor_Department • Appointments │
        │  Medical_Records • Billing        │
        └──────────────────────────────────┘
Flow of One Appointment:

Patient registers → Patients table
Doctor is selected → Doctors table
Appointment is booked → Appointments table (links Patient + Doctor)
Doctor checks patient → Medical_Records table (diagnosis + prescription)
Bill is created → Billing table (links Patient + Appointment)
6. Database Design & ER Diagram
ER Diagram in Words
Departments (1) ───< Doctor_Department >─── (M) Doctors (1) ───< Appointments >─── (M) Patients
                                                              │
                                                              │
                                                       Medical_Records
                                                              │
                                                           Billing
Explanation:
One Department can have Many Doctors — via Doctor_Department
One Doctor can work in Many Departments — via Doctor_Department
One Doctor can have Many Appointments
One Patient can have Many Appointments
One Patient can have Many Medical Records
One Appointment can have One Bill (or zero if not paid yet)
Why Doctor_Department Is Needed?
If we put department_id directly inside Doctors, one doctor could have only one department. But in real life, Dr. Amit Shah works in Cardiology on Monday and also helps in Emergency on Friday. So we need a separate junction table. This is called Many-to-Many and it is the most viva-asked design point.

7. Tables Explained One by One
7.1 Patients
Column	Type	Meaning
patient_id	INT, PK, AUTO_INCREMENT	Unique ID for every patient
name	VARCHAR(100)	Full name
dob	DATE	Date of birth
gender	VARCHAR(10)	Male / Female
phone_number	VARCHAR(15)	Can be NULL — handled by COALESCE
email	VARCHAR(100)	Contact email
address	VARCHAR(255)	Full address
registration_date	DATE	When patient first registered
7.2 Doctors
Column	Type	Meaning
doctor_id	INT, PK	Unique doctor ID
name	VARCHAR(100)	Doctor name
specialization	VARCHAR(100)	Cardiology, Neurology, etc.
phone_number	VARCHAR(15)	Contact
email	VARCHAR(100)	Contact
available_days	VARCHAR(100)	Mon, Wed, Fri
consultation_fee	DECIMAL(10,2)	Fee in Rupees
experience_years	INT	Used for CASE: Junior / Mid / Senior
7.3 Departments
Column	Type	Meaning
department_id	INT, PK	Unique department ID
department_name	VARCHAR(100), UNIQUE	Cardiology, Neurology, etc. — no duplicates
7.4 Doctor_Department (Junction Table)
Column	Type	Meaning
doctor_id	INT, FK → Doctors	Which doctor
department_id	INT, FK → Departments	Which department
PRIMARY KEY	(doctor_id, department_id)	Same pair cannot repeat
7.5 Appointments
Column	Type	Meaning
appointment_id	INT, PK	Unique appointment ID
patient_id	INT, FK → Patients	Who came
doctor_id	INT, FK → Doctors	Who treated
appointment_date	DATE	When
status	VARCHAR(20)	Scheduled / Completed / Cancelled
7.6 Medical_Records
Column	Type	Meaning
record_id	INT, PK	Unique record ID
patient_id	INT, FK	Who
doctor_id	INT, FK	By whom
diagnosis	VARCHAR(255)	Disease found
prescription	VARCHAR(255)	Medicine given
treatment_date	DATE	Treatment day
admission_date	DATE	Admitted on
discharge_date	DATE	Discharged on
7.7 Billing
Column	Type	Meaning
invoice_id	INT, PK	Bill number
patient_id	INT, FK	Who paid
appointment_id	INT, FK	For which appointment
amount	DECIMAL(10,2)	Bill amount
payment_status	VARCHAR(20)	Paid / Pending / Cancelled
payment_date	DATE	Paid on — NULL if pending
8. Relationships: Primary Key & Foreign Key
Primary Key (PK): Uniquely identifies one row. Example: patient_id — no two patients can have same ID.

Foreign Key (FK): A column in one table that points to the PK of another table. It keeps data correct.

Example:

If you try to add an appointment for patient_id = 999 but patient 999 does not exist, MySQL will reject it. That is FK protection.
If you delete a patient, all their appointments, records and bills are also deleted automatically because of ON DELETE CASCADE. This keeps the database clean.
All FKs in This Project:

Appointments.patient_id → Patients.patient_id
Appointments.doctor_id → Doctors.doctor_id
Medical_Records.patient_id → Patients.patient_id
Medical_Records.doctor_id → Doctors.doctor_id
Billing.patient_id → Patients.patient_id
Billing.appointment_id → Appointments.appointment_id (ON DELETE SET NULL — bill stays even if appointment is deleted, for account history)
Doctor_Department.doctor_id → Doctors.doctor_id
Doctor_Department.department_id → Departments.department_id
9. Project Structure / Files
Hospital-Management-System/
│
├── Hospital_Pure_Code_English.sql      ← Main SQL file (No connection code)
├── Hospital_No_Connection.sql          ← Same code, without CREATE DATABASE / USE
├── Hospital_Management_System_Final.sql← Full version with CREATE DATABASE
├── README.md                           ← This file — full documentation
│
└── Screenshots/ (optional for viva)
    ├── tables-list.png
    ├── doctor-rank-output.png
    ├── billing-output.png
    └── risk-level-output.png
10. How to Install & Run — Step by Step
What You Need
Laptop / PC with Windows
MySQL Server 8.0 installed
VS Code + Database Client extension OR MySQL Workbench
Step 1: Open Your Tool
Open VS Code OR MySQL Workbench.

Step 2: Connect With YOUR OWN Connection
Host: localhost
User: root
Password: your MySQL password
Port: 3306
Do not copy anyone else’s connection. Use your own.
Step 3: Select Database
If using the Final file: the file creates the database itself.
If using the Pure Code file: first create the database once:
CREATE DATABASE hospital_management_system;
Then double-click the database name in the left panel to select it.

Step 4: Run the File
Open Hospital_Pure_Code_English.sql
Press Ctrl + A → Click Run
Run it only one time.
Step 5: Verify
SHOW TABLES;
You must see 7 tables. If you see 7, your project is 100% working.

Step 6: Run One Task at a Time for Viva
Select only one query and run it. Example:

SELECT * FROM Doctors WHERE consultation_fee > 1000;
Online Option (No Installation)
If MySQL is not working on your PC, open programiz.com/sql/online-compiler, paste the Pure Code file, and press Run. No connection needed.

11. Sample Data Used in This Project
5 Departments: Cardiology, Neurology, Dermatology, Orthopedics, Pediatrics
5 Doctors: Dr. Amit Shah (18 yrs, Cardiology), Dr. Neha Patel (10 yrs, Neurology), Dr. Ravi Mehta (4 yrs, Dermatology), Dr. Sneha Desai (16 yrs, Cardiology), Dr. Karan Singh (7 yrs, Orthopedics)
5 Patients: Yasvi Savaliya, Rahul Verma, Priya Nair, Aman Gupta, Meera Joshi
6 Appointments: Mix of Scheduled, Completed, Cancelled
4 Medical Records: High BP, Chest Pain, Migraine, Skin Allergy
5 Bills: Mix of Paid, Pending, Cancelled
Note: You can replace this sample data with your own data. The queries will still work because they are based on table structure, not on fixed names.

12. All 12 Tasks — Complete Explanation
Task 1: CRUD Operations
What: Create, Read, Update, Delete.
Why: Every app needs these 4. Hospital needs to add new patients, update address, delete old cancelled appointments.
Queries: INSERT INTO Patients, UPDATE Patients SET address, DELETE FROM Appointments WHERE status = 'Cancelled'

Task 2: WHERE, HAVING, LIMIT
What: Filter rows, filter groups, limit output.
Difference: WHERE filters rows BEFORE grouping. HAVING filters groups AFTER grouping. LIMIT 5 shows only top 5.
Example: Top 5 highest-paying patients using ORDER BY total_paid DESC LIMIT 5.

Task 3: AND, OR, NOT
What: Combine conditions.
Example: status = 'Scheduled' AND doctor_id = 3 — both must be true.
specialization = 'Cardiology' OR specialization = 'Neurology' — any one true is enough.
NOT IN — finds patients who did NOT visit in last year.

Task 4: ORDER BY, GROUP BY
What: Sort results and group them.
Example: Doctors ordered by specialization, then name. Patients counted per doctor using GROUP BY doctor_id.

Task 5: Aggregation — COUNT, SUM, AVG
What: One number from many rows.
Example: COUNT(*) = total patients. SUM(amount) = total revenue. AVG(consultation_fee) = average doctor fee.

Task 6: Primary & Foreign Key Relationships
What: How tables are linked.
Example: Medical Records joined with Patients + Doctors to show “Who treated whom for what disease?” — this proves FK works.

Task 7: JOINS — INNER, LEFT, RIGHT, FULL OUTER
What: Combine two tables.

INNER JOIN: Only matching rows. Doctors + Department names.
LEFT JOIN: All patients, even if they have no appointment.
RIGHT JOIN: All appointments, even if they have no bill — shows unpaid / un-billed appointments.
FULL OUTER JOIN: MySQL does NOT support it directly. So we use LEFT JOIN UNION RIGHT JOIN. This is the most viva-asked trick in the whole project.
Task 8: Subqueries
What: A query inside another query.
Example: Find doctors who handled more than 1 patient — inner query counts appointments, outer query gets doctor names.
Example: Patient who spent the most — inner query finds max spender ID, outer query finds name.

Task 9: Date & Time Functions
What: Work with dates.
Queries:

MONTH() + MONTHNAME() → Visits per month
DATEDIFF(discharge, admission) → Hospital stay in days
DATE_FORMAT(date, '%d-%m-%Y') → Date in Indian format DD-MM-YYYY
DATE_SUB(CURDATE(), INTERVAL 1 YEAR) → Last 1 year
Task 10: String Functions
What: Work with text.
Queries:

UPPER(name) → Name in CAPITAL letters
TRIM(name) → Remove extra spaces
COALESCE(NULLIF(phone, ''), 'Not Available') → If phone is missing, show “Not Available” instead of blank. This is very useful in real hospitals.
Task 11: Window Functions — Very High Weightage
What: Calculate rank / running total WITHOUT collapsing rows. GROUP BY collapses rows. Window functions keep rows and add a new calculated column.
Queries:

RANK() OVER (ORDER BY COUNT(*) DESC) → Rank doctors by patients treated. Rank 1 = busiest doctor.
SUM(monthly_revenue) OVER (ORDER BY month) → Cumulative revenue: Jan + Feb + Mar...
SUM(daily_count) OVER (ORDER BY appointment_date) → Running total of appointments.
Task 12: CASE Expressions — Very High Weightage
What: If-Else in SQL.
Queries:

Patient Risk: >5 records = High, 3–5 = Medium, else Low
Doctor Category: >15 years = Senior, 5–15 = Mid-Level, else Junior
This is used in every real company interview.
13. Important Queries With Output Meaning
Query: Doctor Rank
SELECT d.name, COUNT(a.appointment_id) AS total_patients,
RANK() OVER (ORDER BY COUNT(a.appointment_id) DESC) AS doctor_rank
FROM Doctors d LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name;
Meaning: If Dr. Amit Shah has Rank 1, he treated the most patients.

Query: Cumulative Revenue
SELECT month, monthly_revenue,
SUM(monthly_revenue) OVER (ORDER BY month) AS cumulative_revenue
FROM (SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month, SUM(amount) AS monthly_revenue
FROM Billing WHERE payment_status = 'Paid' GROUP BY month) AS t ORDER BY month;
Meaning: If Jan = 1200, Feb = 1500, then cumulative Feb = 2700. Hospital can see total money collected till that month.

Query: Patient Risk
SELECT p.name, COUNT(m.record_id) AS record_count,
CASE WHEN COUNT(m.record_id) > 5 THEN 'High'
WHEN COUNT(m.record_id) BETWEEN 3 AND 5 THEN 'Medium'
ELSE 'Low' END AS Patient_Risk_Level
FROM Patients p LEFT JOIN Medical_Records m ON p.patient_id = m.patient_id
GROUP BY p.patient_id, p.name;
Meaning: A patient with many medical records needs more care. Hospital can call High-risk patients first.

14. Advanced Concepts Used
Many-to-Many Relationship — Doctor_Department junction table
Window Functions — RANK(), SUM() OVER()
Subqueries — IN, NOT IN, scalar subquery
CASE Expression — If-Else logic in SQL
Date Functions — DATEDIFF, DATE_FORMAT, DATE_SUB, MONTHNAME
String Functions — UPPER, TRIM, COALESCE, NULLIF
Aggregate + HAVING — Filter after grouping
UNION for FULL OUTER JOIN — MySQL workaround
ON DELETE CASCADE / SET NULL — Data safety rules
Derived Tables (Subquery in FROM) — For cumulative revenue without SUM(SUM()) error
15. How to Test That Everything Works
Run these 5 checks. If all 5 pass, your project is perfect:

Test	Query	Expected Result
1. Tables	SHOW TABLES;	7 tables
2. Patients	SELECT COUNT(*) FROM Patients;	5 or more
3. Doctors	SELECT * FROM Doctors WHERE consultation_fee > 1000;	3 doctors
4. Rank	Task 11 Rank query	Rank 1, 2, 3...
5. Risk	Task 12 CASE query	Low / Medium / High
16. Common Errors & How I Fixed Them
Error 1: FULL OUTER JOIN not working
Reason: MySQL does not support FULL OUTER JOIN.
Fix: Use LEFT JOIN UNION RIGHT JOIN.

Error 2: SUM(SUM(amount)) error
Reason: MySQL does not allow nested aggregate in Window Function.
Fix: Use a subquery first, then SUM(monthly_revenue) OVER (...).

Error 3: DEFAULT (CURDATE()) error
Reason: Old MySQL versions do not allow expression default for DATE.
Fix: Removed default, keep plain DATE column.

Error 4: Can't add new command when connection is in closed state
Reason: This is NOT your code. It is the VS Code Database Client extension’s own internal query on information_schema.KEY_COLUMN_USAGE. It happens when you run a big file at once.
Fix: Disconnect, reconnect, and run the file in 3 small parts. Or use MySQL Workbench. Your SQL code is correct.

Error 5: Duplicate data on 2nd run
Reason: INSERT runs again and adds same data twice.
Fix: This file starts with DROP TABLE IF EXISTS — it deletes old tables first, so re-running is safe.

17. Future Improvements
If I get more time, I will add:

Login System: Admin, Doctor, Patient — different access
Rooms & Beds: Which bed is free? Which room is occupied?
Pharmacy Table: Medicine stock, expiry date, price
Lab Tests Table: Blood test, X-Ray, reports
Triggers: When a bill is paid, auto-update payment_date
Stored Procedures: One procedure to book appointment + create bill together
Views: A ready-made view Patient_Full_History for receptionist
Frontend: HTML + Python / PHP page to show this data nicely
Charts: Monthly revenue chart, doctor workload chart
SMS Reminder: Remind patient one day before appointment
18. Viva Questions & Answers — Top 30
Q1. What is DBMS?
A software that stores, manages and retrieves data in an organized way. Example: MySQL.

Q2. What is Primary Key?
A column that uniquely identifies each row. No duplicates, no NULL. Example: patient_id.

Q3. What is Foreign Key?
A column that refers to the Primary Key of another table. It keeps tables linked and prevents wrong data.

Q4. What is the difference between WHERE and HAVING?
WHERE filters rows before grouping. HAVING filters groups after grouping. HAVING is used with GROUP BY.

Q5. What is JOIN?
Combining rows from two or more tables based on a related column.

Q6. Difference between INNER JOIN and LEFT JOIN?
INNER shows only matching rows. LEFT shows all rows from left table, even if no match on right.

Q7. Does MySQL support FULL OUTER JOIN?
No. We use LEFT JOIN UNION RIGHT JOIN.

Q8. What is Subquery?
A query inside another query. Inner query runs first, outer query uses its result.

Q9. What is Window Function?
A function that calculates rank / running total without collapsing rows, using OVER().

Q10. Difference between RANK() and DENSE_RANK()?
If two people tie for Rank 1, RANK() gives next rank as 3 (1,1,3). DENSE_RANK() gives next as 2 (1,1,2).

Q11. What is CASE?
If-Else in SQL. Example: If experience > 15 then Senior else Junior.

Q12. What is GROUP BY?
Groups rows with same value together, so we can use COUNT, SUM, AVG on each group.

Q13. What is the use of Doctor_Department table?
To handle Many-to-Many: one doctor in many departments, one department with many doctors.

Q14. What is ON DELETE CASCADE?
If a patient is deleted, all their appointments, records and bills are also deleted automatically.

Q15. What is ON DELETE SET NULL?
If an appointment is deleted, the bill’s appointment_id becomes NULL, but the bill itself stays for account history.

Q16. What is DATEDIFF?
Difference between two dates in days. Used here for hospital stay duration.

Q17. What is COALESCE?
Returns first non-NULL value. Used to show “Not Available” when phone is missing.

Q18. What is NULLIF?
If two values are equal, returns NULL. Used with COALESCE to treat empty string as missing.

Q19. What is AUTO_INCREMENT?
MySQL automatically gives 1, 2, 3... for PK. You don’t need to type ID manually.

Q20. What is DECIMAL(10,2)?
Number with 10 total digits, 2 after decimal. Used for money: 1200.00.

Q21. Why did you use UNION?
To combine LEFT JOIN + RIGHT JOIN results and simulate FULL OUTER JOIN.

Q22. What is the difference between COUNT(*) and COUNT(column)?
COUNT(*) counts all rows including NULL. COUNT(column) counts only non-NULL values in that column.

Q23. What is a View?
A saved query that looks like a table. (Future improvement in this project.)

Q24. What is a Trigger?
Code that runs automatically when INSERT / UPDATE / DELETE happens.

Q25. What is Normalization?
Organizing tables to reduce duplicate data. This project is in 3NF — no repeated data.

Q26. How do you find patients who never booked an appointment?
SELECT * FROM Patients WHERE patient_id NOT IN (SELECT patient_id FROM Appointments);

Q27. How do you find the patient who spent the most?
Subquery: find max spender ID from Billing, then find name from Patients.

Q28. How do you find cumulative revenue?
Subquery for monthly revenue + Window Function SUM() OVER (ORDER BY month).

Q29. Why did you not store Risk Level in the table?
Because it changes when new records are added. It is better to calculate it live with CASE.

Q30. What is the hardest part of this project?
Fixing MySQL-specific errors — FULL OUTER JOIN and SUM(SUM()) — and designing the Many-to-Many Doctor-Department relationship correctly.

19. Conclusion
This project proves that a hospital does not need expensive software to manage patients. With just MySQL, 7 well-designed tables, and smart queries, we can:

Register patients in seconds
See full medical history
Rank doctors by workload
Track pending bills
Calculate stay duration and risk level
Get monthly and cumulative revenue
It covers all 12 tasks from the PDF, uses advanced SQL that is asked in interviews, and is error-free and re-runnable.

This is not just a college project — it is a real system that a small clinic in Surat could actually use from tomorrow.

🙏 Thank You
“A good database does not just store data. It answers questions before you ask them.”

Made with care for GTU PBL / DBMS Project — Hospital Management System.

— End of README —
