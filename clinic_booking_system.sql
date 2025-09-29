-- Create the database
CREATE DATABASE clinic_booking_system;
USE clinic_booking_system;

-- Table: Specialties
CREATE TABLE Specialties (
    specialty_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Table: Doctors
CREATE TABLE Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    specialty_id INT NOT NULL,
    FOREIGN KEY (specialty_id) REFERENCES Specialties(specialty_id)
);

-- Table: Patients
CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- Table: PatientProfiles (One-to-One with Patients)
CREATE TABLE PatientProfiles (
    profile_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL UNIQUE,
    date_of_birth DATE NOT NULL,
    blood_type VARCHAR(3),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- Table: Appointments
CREATE TABLE Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status ENUM('Scheduled','Completed','Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    UNIQUE (doctor_id, appointment_date) -- prevents double booking
);

-- Table: Medications
CREATE TABLE Medications (
    medication_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Table: Prescriptions (Many-to-Many between Appointments & Medications)
CREATE TABLE Prescriptions (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    medication_id INT NOT NULL,
    dosage VARCHAR(50) NOT NULL,
    duration_days INT NOT NULL,
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id),
    FOREIGN KEY (medication_id) REFERENCES Medications(medication_id),
    UNIQUE (appointment_id, medication_id) -- avoid duplicate entries
);

-- Specialties
INSERT INTO Specialties (name) VALUES ('Dentist'), ('Cardiologist');

-- Doctors
INSERT INTO Doctors (name, email, specialty_id)
VALUES ('Dr. Alice','alice@clinic.com',1),
       ('Dr. Bob','bob@clinic.com',2);

-- Patients
INSERT INTO Patients (name,email)
VALUES ('John Doe','john@example.com'),
       ('Jane Smith','jane@example.com');

-- Patient Profiles
INSERT INTO PatientProfiles (patient_id, date_of_birth, blood_type)
VALUES (1,'1990-05-12','O+'),
       (2,'1985-09-23','A-');

-- Appointments
INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status)
VALUES (1,1,'2025-10-01 10:00:00','Scheduled'),
       (2,2,'2025-10-02 14:00:00','Scheduled');

-- Medications
INSERT INTO Medications (name) VALUES ('Paracetamol'),('Amoxicillin');

-- Prescriptions
INSERT INTO Prescriptions (appointment_id, medication_id, dosage, duration_days)
VALUES (1,1,'500mg',5),
       (2,2,'250mg',7);
