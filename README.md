Hospital Management System
A MySQL database project for managing patients, doctors, appointments, medical records and billing in a hospital.

Features
Patient registration and medical history
Doctor details with specialization and experience
Appointment booking with status
Medical records with diagnosis and prescription
Billing with payment status
Reports using GROUP BY, JOINS, Subqueries, Window Functions and CASE
Tables
Patients - patient_id, name, dob, gender, phone_number, email, address, registration_date
Doctors - doctor_id, name, specialization, phone_number, email, available_days, consultation_fee, experience_years
Departments - department_id, department_name
Doctor_Department - doctor_id, department_id
Appointments - appointment_id, patient_id, doctor_id, appointment_date, status
Medical_Records - record_id, patient_id, doctor_id, diagnosis, prescription, treatment_date, admission_date, discharge_date
Billing - invoice_id, patient_id, appointment_id, amount, payment_status, payment_date
How to Run
Open VS Code or MySQL Workbench
Connect to MySQL with your own connection
Select the database hospital_management_system
Open Hospital_Pure_Code_English.sql
Run the file
Check with: SHOW TABLES;
Tasks Covered
CRUD Operations
WHERE, HAVING, LIMIT
AND, OR, NOT
ORDER BY, GROUP BY
Aggregation - COUNT, SUM, AVG
Primary Key and Foreign Key Relationships
JOINS - INNER, LEFT, RIGHT, FULL OUTER
Subqueries
Date and Time Functions
String Functions
Window Functions
CASE Expressions
Conclusion
This project helps a hospital to store patient data, track appointments, check medical history and manage billing easily using MySQL.


