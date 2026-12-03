CREATE TABLE services (
    service_id   SERIAL PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE patients (
    patient_id VARCHAR(32) PRIMARY KEY,
    full_name  VARCHAR(150) NOT NULL,
    age        INT NOT NULL CHECK (age >= 0)
);

CREATE TABLE admissions (
    admission_id       BIGINT AUTO_INCREMENT PRIMARY KEY,
    patient_id         VARCHAR(32) NOT NULL REFERENCES patients(patient_id),
    service_id         INT NOT NULL REFERENCES services(service_id),
    arrival_date       DATE NOT NULL,
    departure_date     DATE,
    satisfaction_score SMALLINT,
    CONSTRAINT chk_dates CHECK (departure_date IS NULL OR departure_date >= arrival_date)
);

CREATE TABLE staff (
    staff_id   VARCHAR(32) PRIMARY KEY,
    staff_name VARCHAR(150) NOT NULL,
    role       VARCHAR(80) NOT NULL,
    service_id INT NOT NULL REFERENCES services(service_id)
);

CREATE TABLE staff_schedules (
    staff_id    VARCHAR(32) NOT NULL REFERENCES staff(staff_id),
    week_number INT NOT NULL CHECK (week_number > 0),
    is_present  SMALLINT NOT NULL CHECK (is_present IN (0, 1)),
    PRIMARY KEY (staff_id, week_number)
);

CREATE TABLE weekly_service_metrics (
    service_id             INT NOT NULL REFERENCES services(service_id),
    week_number            INT NOT NULL CHECK (week_number > 0),
    calendar_month         SMALLINT NOT NULL CHECK (calendar_month BETWEEN 1 AND 12),
    available_beds         INT NOT NULL CHECK (available_beds >= 0),
    patients_requested     INT NOT NULL CHECK (patients_requested >= 0),
    patients_admitted      INT NOT NULL CHECK (patients_admitted >= 0),
    patients_refused       INT NOT NULL CHECK (patients_refused >= 0),
    avg_patient_satisfaction NUMERIC(5,2),
    staff_morale_score     NUMERIC(5,2),
    PRIMARY KEY (service_id, week_number)
);

CREATE TABLE service_events (
    event_id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    service_id        INT NOT NULL REFERENCES services(service_id),
    week_number       INT NOT NULL CHECK (week_number > 0),
    event_description VARCHAR(255) NOT NULL
);


SHOW TABLES;