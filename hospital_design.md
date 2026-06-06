##  BREAK DOWN OF MY HOSPITAL DESIGN

#### CIRCULAR DEPENDENCIES
First of all, I allowed the tables to be created without using any foreign keys, and then i used ALTER TABLE command to add the constraints to each of the tables as a FOREIGN KEY.

#### WHY USE JSONB
TO my level of understanding, medical prescriptions can be dicey and require varying conditions such as 'keep refrigerated'. If I use normal JSON, I would have to create as many columns as there are variations, thereby making the data bulky. But with JSONB, I can index better, reference only necessary conditions per prescription. This is my understanding on it. I believe I may still have to study deeper.

#### ON DELETE RULES
This is where I had to study more and more, trying to understand the differences between SET NULL, RESTRICT and CASCADE

##### ON DELETE SET NULL 
ALTER TABLE hospital.doctors
    ADD CONSTRAINT fk_doctor_department FOREIGN KEY (department_id) REFERENCES hospital.departments(department_id) ON DELETE SET NULL;

ALTER TABLE hospital.departments
    ADD CONSTRAINT fk_department_doctor FOREIGN KEY (head_doctor_id) REFERENCES hospital.doctors(doctor_id) ON DELETE SET NULL;

I used SET NULL In both instances, because they are optional dependencies. In the event that a department is deleted, then the doctors remain, only unassigned. Also, if the head doctor of a department is deleted, the department remains without a head doctor.

##### ON DELETE CASCADE 
ALTER TABLE hospital.medical_records
    ADD CONSTRAINT fk_medical_record_appointment FOREIGN KEY (appointment_reference_id) REFERENCES hospital.appointments(appointment_id) ON DELETE CASCADE;

In this instance, because a medical record poitns to an apointment id, when the appointment is deleted (i.e. it never happened), then there is no rationale for the records of the appointment to exist, hence we use CASCADE.

##### ON DELETE RESTRICT
ALTER TABLE hospital.appointments
    ADD CONSTRAINT fk_appointment_patient FOREIGN KEY (patient_id) REFERENCES hospital.patients(patient_id) ON DELETE RESTRICT,
    ADD CONSTRAINT fk_appointment_doctor FOREIGN KEY (doctor_id) REFERENCES hospital.doctors(doctor_id) ON DELETE RESTRICT,
    ADD CONSTRAINT fk_appointment_department FOREIGN KEY (department_id) REFERENCES hospital.departments(department_id) ON DELETE RESTRICT;

In this instance (and others too), I restricted the deletion of the information because they are highly linked to critical hospital data. For example, I restricted a patient from being deleted when he/she currently have a pending appointment, or a doctor being deleted when he has an asigned patient to see, or a department being deleted when there are patients still assigned to it.