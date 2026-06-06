CREATE SCHEMA IF NOT EXISTS hospital;

CREATE TABLE IF NOT EXISTS hospital.patients (
    patient_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(20),
    contact_number VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    address TEXT,
    blood_type VARCHAR(3),
    emergency_contact_name VARCHAR(100),
    emergency_contact_number VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMPZ,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMPZ
);

CREATE TABLE IF NOT EXISTS hospital.doctors (
    doctor_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialization VARCHAR (100),
    contact_number VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    license_number VARCHAR(50) UNIQUE,
    department_id BIGINT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMPZ,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMPZ
);

CREATE TABLE IF NOT EXISTS hospital.departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR (100) NOT NULL UNIQUE,
    floor_number INT,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    head_doctor_id BIGINT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMPZ,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMPZ
);

CREATE TABLE IF NOT EXISTS hospital.appointments (
    appointment_id BIGSERIAL PRIMARY KEY,
    patient_id BIGINT NOT NULL,
    doctor_id BIGINT NOT NULL,
    department_id BIGINT NOT NULL,
    appointment_date TIMESTAMP NOT NULL,
    appointment_status VARCHAR(20) NOT NULL,
    room_number VARCHAR(10),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMPZ,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMPZ
);

CREATE TABLE IF NOT EXISTS hospital.medical_records (
    record_id BIGSERIAL PRIMARY KEY,
    appointment_reference_id BIGINT NOT NULL,
    diagnosis_code VARCHAR(10),
    treatment_notes TEXT,
    prescription JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMPZ,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMPZ
);

CREATE TABLE IF NOT EXISTS hospital.wards (
    ward_id BIGSERIAL PRIMARY KEY,
    ward_name VARCHAR(100) NOT NULL UNIQUE,
    capacity INT NOT NULL,
    current_occupancy INT NOT NULL,
    type VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMPZ,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMPZ
);

CREATE TABLE IF NOT EXISTS hospital.admissions (
    admission_id BIGSERIAL PRIMARY KEY,
    patient_id BIGINT NOT NULL,
    admitting_doctor_id BIGINT NOT NULL,
    ward_id BIGINT NOT NULL,
    admission_date TIMESTAMP NOT NULL,
    discharge_date TIMESTAMP,
    reason_for_admission TEXT,
    reason_for_discharge TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMPZ,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMPZ
);

ALTER TABLE hospital.doctors
    ADD CONSTRAINT fk_doctor_department FOREIGN KEY (department_id) REFERENCES hospital.departments(department_id) ON DELETE SET NULL;

ALTER TABLE hospital.departments
    ADD CONSTRAINT fk_department_doctor FOREIGN KEY (head_doctor_id) REFERENCES hospital.doctors(doctor_id) ON DELETE SET NULL;

ALTER TABLE hospital.appointments
    ADD CONSTRAINT fk_appointment_patient FOREIGN KEY (patient_id) REFERENCES hospital.patients(patient_id) ON DELETE RESTRICT,
    ADD CONSTRAINT fk_appointment_doctor FOREIGN KEY (doctor_id) REFERENCES hospital.doctors(doctor_id) ON DELETE RESTRICT,
    ADD CONSTRAINT fk_appointment_department FOREIGN KEY (department_id) REFERENCES hospital.departments(department_id) ON DELETE RESTRICT;

ALTER TABLE hospital.medical_records
    ADD CONSTRAINT fk_medical_record_appointment FOREIGN KEY (appointment_reference_id) REFERENCES hospital.appointments(appointment_id) ON DELETE CASCADE;

ALTER TABLE hospital.admissions
    ADD CONSTRAINT fk_admission_patient FOREIGN KEY (patient_id) REFERENCES hospital.patients(patient_id) ON DELETE RESTRICT,
    ADD CONSTRAINT fk_admission_doctor FOREIGN KEY (admitting_doctor_id) REFERENCES hospital.doctors(doctor_id) ON DELETE RESTRICT,
    ADD CONSTRAINT fk_admission_ward FOREIGN KEY (ward_id) REFERENCES hospital.wards(ward_id) ON DELETE RESTRICT;

ALTER TABLE hospital.patients
    ADD CONSTRAINT chk_blood_type CHECK (blood_type IN ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'));

ALTER TABLE hospital.appointments
    ADD CONSTRAINT chk_appointment_status CHECK (appointment_status IN ('scheduled', 'confirmed', 'in_progress', 'completed', 'cancelled', 'no_show'));

