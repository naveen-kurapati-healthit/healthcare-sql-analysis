-- Sample schema for Healthcare SQL Analysis (portfolio/practice project)
-- Synthetic/sample structure only. Do not load real patient data into a public project.

CREATE TABLE patients (
    patient_id INTEGER PRIMARY KEY,
    date_of_birth DATE,
    gender VARCHAR(20),
    zip_code VARCHAR(10)
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);

CREATE TABLE providers (
    provider_id INTEGER PRIMARY KEY,
    provider_name VARCHAR(100) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE appointments (
    appointment_id INTEGER PRIMARY KEY,
    patient_id INTEGER REFERENCES patients(patient_id),
    provider_id INTEGER REFERENCES providers(provider_id),
    department_id INTEGER REFERENCES departments(department_id),
    appointment_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL  -- Completed, No-Show, Cancelled
);

CREATE TABLE encounters (
    encounter_id INTEGER PRIMARY KEY,
    patient_id INTEGER REFERENCES patients(patient_id),
    department_id INTEGER REFERENCES departments(department_id),
    encounter_date DATE NOT NULL,
    encounter_type VARCHAR(50)
);
