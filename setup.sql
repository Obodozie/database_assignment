CREATE SCHEMA IF NOT EXISTS joshuadb;

CREATE TABLE IF NOT EXISTS joshuadb.employees (
    id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR (255) NOT NULL,
    last_name VARCHAR (255) NOT NULL,
    email VARCHAR (255) NOT NULL UNIQUE,
    salary DECIMAL (10, 2) NOT NULL CHECK (salary >= 0),
    department_id BIGINT,
    hire_date DATE NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS joshuadb.departments (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR (255) NOT NULL UNIQUE,
    location VARCHAR (255) NOT NULL,
    manager_id BIGINT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE joshuadb.departments
    ADD CONSTRAINT fk_departments_manager
    FOREIGN KEY (manager_id) REFERENCES joshuadb.employees (id) ON DELETE SET NULL;

ALTER TABLE joshuadb.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES joshuadb.departments (id) ON DELETE SET NULL;


INSERT INTO joshuadb.departments (name, location) VALUES
('UI/UX', 'Enugu'),
('Marketing', 'Owerri'),
('Human Resources', 'Enugu')
ON CONFLICT (name) DO NOTHING;

INSERT INTO joshuadb.employees (first_name, last_name, email, salary, department_id, hire_date) 
VALUES
('Joshua', 'Smith', 'joshua.smith@example.com', 75000.00, 1, '2023-01-15'),
('Emily', 'Johnson', 'emilyj@gmail.com', 65000.00, 2, '2023-02-20'),
('Michael', 'Brown', 'michael.brown@example.com', 70000.00, 3, '2023-03-10'),  
('Sarah', 'Davis', 'sarah.davis@example.com', 60000.00, 1, '2023-04-05'),
('Emmanuel', 'Okafor', 'emmanuel.okafor@example.com', 65000.00, 2, '2023-05-15'),
('Shadrach', 'Ajaegbu', 'shedma2@yahoo.com', 70000.00, 3, '2023-06-01'),
('Joshua', 'Obodozie', 'joshuaobodo@yahoo.com', 75000.00, 1, '2023-07-01'),
('Chinedu', 'Eze', 'chinedu.eze@yahoo.com', 65000.00, 2, '2023-08-01'),
('Amaka', 'Nwosu', 'amaka.nwosu@example.com', 60000.00, 1, '2023-09-01'),
('Chukwuemeka', 'Okeke', 'chukwuemeka.okeke@example.com', 65000.00, 2, '2023-10-01');

