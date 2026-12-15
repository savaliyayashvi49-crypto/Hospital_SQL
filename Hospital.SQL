

USE hospital_management_system;


CREATE TABLE IF NOT EXISTS Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    dob DATE,
    gender VARCHAR(10),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(255),
    registration_date DATE
);

CREATE TABLE IF NOT EXISTS Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    available_days VARCHAR(100),
    consultation_fee DECIMAL(10,2),
    experience_years INT DEFAULT 0
);

CREATE TABLE IF NOT EXISTS Departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Doctor_Department (
    doctor_id INT,
    department_id INT,
    PRIMARY KEY (doctor_id, department_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE CASCADE,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20) DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Medical_Records (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    diagnosis VARCHAR(255),
    prescription VARCHAR(255),
    treatment_date DATE,
    admission_date DATE,
    discharge_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Billing (
    invoice_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    appointment_id INT,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20) DEFAULT 'Pending',
    payment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE,
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id) ON DELETE SET NULL
);

-- 2. SAMPLE DATA
INSERT INTO Departments (department_name) VALUES ('Cardiology'),('Neurology'),('Dermatology'),('Orthopedics'),('Pediatrics');
INSERT INTO Doctors (name, specialization, phone_number, email, available_days, consultation_fee, experience_years) VALUES
('Dr. Amit Shah','Cardiology','9876500001','amit@hospital.com','Mon,Wed,Fri',1200,18),
('Dr. Neha Patel','Neurology','9876500002','neha@hospital.com','Tue,Thu,Sat',1500,10),
('Dr. Ravi Mehta','Dermatology','9876500003','ravi@hospital.com','Mon,Tue,Wed',800,4),
('Dr. Sneha Desai','Cardiology','9876500004','sneha@hospital.com','Thu,Fri,Sat',1100,16),
('Dr. Karan Singh','Orthopedics','9876500005','karan@hospital.com','Mon,Thu',900,7);
INSERT INTO Doctor_Department (doctor_id, department_id) VALUES (1,1),(2,2),(3,3),(4,1),(5,4);
INSERT INTO Patients (name, dob, gender, phone_number, email, address, registration_date) VALUES
('Yasvi Savaliya','2005-05-10','Female','9974978095','yasvi@gmail.com','Katargam, Surat','2025-01-12'),
('Rahul Verma','1998-03-15','Male','9876500011','rahul@gmail.com','Adajan, Surat','2025-06-20'),
('Priya Nair','2000-08-22','Female',NULL,'priya@gmail.com','Vesu, Surat','2024-11-05'),
('Aman Gupta','1995-12-01','Male','9876500013','aman@gmail.com','Varachha, Surat','2026-01-10'),
('Meera Joshi','2002-02-18','Female','9876500014','meera@gmail.com','Pal, Surat','2026-02-15');
INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status) VALUES
(1,1,'2026-01-10','Completed'),(1,1,'2026-02-05','Scheduled'),
(2,2,'2026-01-15','Completed'),(3,3,'2026-01-20','Scheduled'),
(4,1,'2025-05-10','Cancelled'),(5,4,'2026-02-12','Scheduled');
INSERT INTO Medical_Records (patient_id, doctor_id, diagnosis, prescription, treatment_date, admission_date, discharge_date) VALUES
(1,1,'High BP','Amlodipine','2026-01-10','2026-01-10','2026-01-12'),
(1,1,'Chest Pain','ECG + Rest','2026-02-05','2026-02-05','2026-02-06'),
(2,2,'Migraine','Paracetamol','2026-01-15','2026-01-15','2026-01-15'),
(3,3,'Skin Allergy','Cetirizine','2026-01-20','2026-01-20','2026-01-20');
INSERT INTO Billing (patient_id, appointment_id, amount, payment_status, payment_date) VALUES
(1,1,1200,'Paid','2026-01-10'),(1,2,1200,'Pending',NULL),
(2,3,1500,'Paid','2026-01-15'),(3,4,800,'Pending',NULL),
(4,5,1200,'Cancelled',NULL);

INSERT INTO Patients (name, dob, gender, phone_number, email, address) VALUES ('Test Patient','2001-01-01','Male','9000000001','test@gmail.com','Surat');
UPDATE Patients SET address = 'New Address, Katargam, Surat' WHERE patient_id = 1;
DELETE FROM Appointments WHERE status = 'Cancelled' AND appointment_date < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);
SELECT * FROM Patients WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);
SELECT p.patient_id, p.name, SUM(b.amount) AS total_paid FROM Patients p JOIN Billing b ON p.patient_id = b.patient_id WHERE b.payment_status = 'Paid' GROUP BY p.patient_id, p.name ORDER BY total_paid DESC LIMIT 5;
SELECT * FROM Doctors WHERE consultation_fee > 1000;
SELECT doctor_id, COUNT(*) AS total_app FROM Appointments GROUP BY doctor_id HAVING COUNT(*) > 1;


SELECT * FROM Appointments WHERE status = 'Scheduled' AND doctor_id = 3;
SELECT * FROM Doctors WHERE specialization = 'Cardiology' OR specialization = 'Neurology';
SELECT * FROM Patients WHERE patient_id NOT IN (SELECT patient_id FROM Appointments WHERE appointment_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR));


SELECT * FROM Doctors ORDER BY specialization, name;
SELECT d.doctor_id, d.name, COUNT(a.appointment_id) AS total_patients FROM Doctors d LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id GROUP BY d.doctor_id, d.name;
SELECT dept.department_name, SUM(b.amount) AS total_revenue FROM Departments dept JOIN Doctor_Department dd ON dept.department_id = dd.department_id JOIN Doctors doc ON dd.doctor_id = doc.doctor_id JOIN Appointments a ON doc.doctor_id = a.doctor_id JOIN Billing b ON a.appointment_id = b.appointment_id WHERE b.payment_status = 'Paid' GROUP BY dept.department_name;


SELECT COUNT(*) AS total_patients FROM Patients;
SELECT SUM(amount) AS total_revenue FROM Billing WHERE payment_status = 'Paid';
SELECT AVG(consultation_fee) AS avg_fee FROM Doctors;


SELECT m.record_id, p.name AS patient_name, d.name AS doctor_name, m.diagnosis FROM Medical_Records m JOIN Patients p ON m.patient_id = p.patient_id JOIN Doctors d ON m.doctor_id = d.doctor_id;
SELECT b.invoice_id, b.amount, a.appointment_date, a.status FROM Billing b JOIN Appointments a ON b.appointment_id = a.appointment_id;

-- TASK 7: JOINS
SELECT d.name, d.specialization, dept.department_name FROM Doctors d INNER JOIN Doctor_Department dd ON d.doctor_id = dd.doctor_id INNER JOIN Departments dept ON dd.department_id = dept.department_id;
SELECT p.name, a.appointment_date, a.status FROM Patients p LEFT JOIN Appointments a ON p.patient_id = a.patient_id WHERE a.status = 'Completed';
SELECT a.appointment_id, a.appointment_date, b.invoice_id FROM Billing b RIGHT JOIN Appointments a ON b.appointment_id = a.appointment_id WHERE b.invoice_id IS NULL;
SELECT p.patient_id, p.name, a.appointment_id FROM Patients p LEFT JOIN Appointments a ON p.patient_id = a.patient_id WHERE a.appointment_id IS NULL UNION SELECT p.patient_id, p.name, a.appointment_id FROM Patients p RIGHT JOIN Appointments a ON p.patient_id = a.patient_id WHERE p.patient_id IS NULL;
SELECT * FROM Patients WHERE patient_id NOT IN (SELECT patient_id FROM Appointments);

-- TASK 8: Subqueries
SELECT name FROM Doctors WHERE doctor_id IN (SELECT doctor_id FROM Appointments GROUP BY doctor_id HAVING COUNT(*) > 1);
SELECT name FROM Patients WHERE patient_id = (SELECT patient_id FROM Billing GROUP BY patient_id ORDER BY SUM(amount) DESC LIMIT 1);
SELECT * FROM Appointments WHERE doctor_id IN (SELECT doctor_id FROM Doctors WHERE specialization = 'Dermatology');


SELECT MONTH(appointment_date) AS month_no, MONTHNAME(appointment_date) AS month_name, COUNT(*) AS visits FROM Appointments GROUP BY month_no, month_name ORDER BY month_no;
SELECT record_id, patient_id, DATEDIFF(discharge_date, admission_date) AS stay_days FROM Medical_Records;
SELECT record_id, DATE_FORMAT(treatment_date, '%d-%m-%Y') AS formatted_date FROM Medical_Records;


SELECT UPPER(name) AS name_upper FROM Patients;
SELECT TRIM(name) AS name_trimmed FROM Doctors;
SELECT name, COALESCE(NULLIF(phone_number, ''), 'Not Available') AS phone_display FROM Patients;


SELECT d.name, COUNT(a.appointment_id) AS total_patients, RANK() OVER (ORDER BY COUNT(a.appointment_id) DESC) AS doctor_rank FROM Doctors d LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id GROUP BY d.doctor_id, d.name;
SELECT month, monthly_revenue, SUM(monthly_revenue) OVER (ORDER BY month) AS cumulative_revenue FROM (SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month, SUM(amount) AS monthly_revenue FROM Billing WHERE payment_status = 'Paid' GROUP BY month) AS t ORDER BY month;
SELECT appointment_date, daily_count, SUM(daily_count) OVER (ORDER BY appointment_date) AS running_total FROM (SELECT appointment_date, COUNT(*) AS daily_count FROM Appointments GROUP BY appointment_date) AS t ORDER BY appointment_date;


SELECT p.patient_id, p.name, COUNT(m.record_id) AS record_count, CASE WHEN COUNT(m.record_id) > 5 THEN 'High' WHEN COUNT(m.record_id) BETWEEN 3 AND 5 THEN 'Medium' ELSE 'Low' END AS Patient_Risk_Level FROM Patients p LEFT JOIN Medical_Records m ON p.patient_id = m.patient_id GROUP BY p.patient_id, p.name;
SELECT name, experience_years, CASE WHEN experience_years > 15 THEN 'Senior' W