DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS services;
DROP TABLE IF EXISTS patients;
DROP TABLE IF EXISTS dentists;

CREATE TABLE dentists (
    dentist_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    specialty TEXT NOT NULL,
    phone TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    license_number TEXT UNIQUE NOT NULL
);

CREATE TABLE patients (
    patient_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    date_of_birth DATE NOT NULL,
    gender CHAR(1),
    phone TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    insurance_provider TEXT
);

CREATE TABLE services (
    service_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT NOT NULL,
    base_cost NUMERIC(8,2) NOT NULL
);

CREATE TABLE appointments (
    appointment_id INTEGER PRIMARY KEY,
    patient_id INTEGER NOT NULL REFERENCES patients(patient_id),
    dentist_id INTEGER NOT NULL REFERENCES dentists(dentist_id),
    service_id INTEGER NOT NULL REFERENCES services(service_id),
    appointment_date TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    status TEXT NOT NULL,
    notes TEXT
);

CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    appointment_id INTEGER NOT NULL REFERENCES appointments(appointment_id),
    amount NUMERIC(8,2) NOT NULL,
    payment_date DATE NOT NULL,
    method TEXT NOT NULL,
    status TEXT NOT NULL,
    reference TEXT
);

INSERT INTO dentists (dentist_id, first_name, last_name, specialty, phone, email, license_number) VALUES
(1, 'Emily', 'Carter', 'General Dentistry', '555-1001', 'emily.carter@smileclinic.com', 'DNT-10234'),
(2, 'Marcus', 'Li', 'Orthodontics', '555-1002', 'marcus.li@smileclinic.com', 'DNT-10258'),
(3, 'Nina', 'Singh', 'Endodontics', '555-1003', 'nina.singh@smileclinic.com', 'DNT-10301'),
(4, 'Hannah', 'Brooks', 'Pediatric Dentistry', '555-1004', 'hannah.brooks@smileclinic.com', 'DNT-10345'),
(5, 'Victor', 'Romero', 'Periodontics', '555-1005', 'victor.romero@smileclinic.com', 'DNT-10378'),
(6, 'Alan', 'Pierce', 'Prosthodontics', '555-1006', 'alan.pierce@smileclinic.com', 'DNT-10402'),
(7, 'Lisa', 'Patel', 'Cosmetic Dentistry', '555-1007', 'lisa.patel@smileclinic.com', 'DNT-10425'),
(8, 'Robert', 'Kim', 'Oral Surgery', '555-1008', 'robert.kim@smileclinic.com', 'DNT-10448'),
(9, 'Sophia', 'Grant', 'General Dentistry', '555-1009', 'sophia.grant@smileclinic.com', 'DNT-10471'),
(10, 'Daniel', 'Ortiz', 'General Dentistry', '555-1010', 'daniel.ortiz@smileclinic.com', 'DNT-10495');

INSERT INTO patients (patient_id, first_name, last_name, date_of_birth, gender, phone, email, insurance_provider) VALUES
(1, 'John', 'Doe', '1985-06-15', 'M', '555-2001', 'john.doe@example.com', 'Delta Dental'),
(2, 'Maria', 'Lopez', '1992-03-22', 'F', '555-2002', 'maria.lopez@example.com', 'Guardian Life'),
(3, 'Kevin', 'Mills', '1978-11-02', 'M', '555-2003', 'kevin.mills@example.com', 'Aetna'),
(4, 'Amber', 'Nguyen', '2001-12-01', 'F', '555-2004', 'amber.nguyen@example.com', 'Cigna'),
(5, 'Brian', 'Thompson', '1965-07-19', 'M', '555-2005', 'brian.thompson@example.com', 'UnitedHealthcare'),
(6, 'Elise', 'Carter', '1990-02-10', 'F', '555-2006', 'elise.carter@example.com', 'Blue Cross'),
(7, 'Xavier', 'Patel', '2003-09-08', 'M', '555-2007', 'xavier.patel@example.com', 'Delta Dental'),
(8, 'Priya', 'Desai', '1988-05-30', 'F', '555-2008', 'priya.desai@example.com', 'UnitedHealthcare'),
(9, 'Thomas', 'Brooks', '1972-04-17', 'M', '555-2009', 'thomas.brooks@example.com', 'Cigna'),
(10, 'Chloe', 'Reed', '1995-08-25', 'F', '555-2010', 'chloe.reed@example.com', 'Guardian Life');

INSERT INTO services (service_id, name, description, base_cost) VALUES
(1, 'Comprehensive Exam', 'Full oral and facial exam with charting', 85.00),
(2, 'Routine Cleaning', 'Standard prophylaxis for adults', 120.00),
(3, 'Dental X-Ray', 'Bitewing and panoramic imaging', 95.00),
(4, 'Filling (One Surface)', 'Composite filling for a single surface cavity', 150.00),
(5, 'Crown Preparation', 'Preparation and impressions for single crown', 900.00),
(6, 'Root Canal (Molar)', 'Endodontic therapy for a molar tooth', 1250.00),
(7, 'Tooth Extraction', "Simple extraction with anesthesia", 400.00),
(8, 'Periodontal Maintenance', 'Scaling and root planing follow-up visit', 180.00),
(9, 'Night Guard Fitting', 'Custom upper night guard to prevent grinding', 350.00),
(10, 'Teeth Whitening (In-office)', 'Single-visit whitening with protective trays', 450.00);

INSERT INTO appointments (appointment_id, patient_id, dentist_id, service_id, appointment_date, status, notes) VALUES
(1, 1, 1, 1, '2025-01-08 09:00:00', 'Completed', 'Annual exam and chart update'),
(2, 2, 2, 2, '2025-01-09 10:30:00', 'Completed', 'Routine cleaning and polish'),
(3, 3, 3, 4, '2025-01-12 14:00:00', 'Scheduled', 'Composite filling for upper molar'),
(4, 4, 5, 7, '2025-01-15 08:00:00', 'Completed', 'Remove wisdom tooth #32'),
(5, 5, 4, 8, '2025-01-18 11:00:00', 'Completed', 'Quarterly periodontal maintenance'),
(6, 6, 6, 5, '2025-01-20 13:00:00', 'Scheduled', 'Prep for crown on tooth #14'),
(7, 7, 1, 3, '2025-01-22 15:30:00', 'Cancelled', 'Patient called to reschedule'),
(8, 8, 7, 10, '2025-01-25 09:30:00', 'Scheduled', 'Desire brighter smile for wedding'),
(9, 9, 8, 6, '2025-01-26 16:00:00', 'Completed', 'Root canal after trauma to tooth #19'),
(10, 10, 9, 9, '2025-01-28 12:30:00', 'Completed', 'Night guard fitting for bruxism');

INSERT INTO payments (payment_id, appointment_id, amount, payment_date, method, status, reference) VALUES
(1, 1, 85.00, '2025-01-08', 'Insurance', 'Posted', 'INS-5521'),
(2, 2, 120.00, '2025-01-09', 'Credit Card', 'Posted', 'CC-4418'),
(3, 3, 50.00, '2025-01-10', 'Credit Card', 'Pending', 'CC-4419'),
(4, 3, 100.00, '2025-01-11', 'Insurance', 'Pending', 'INS-5522'),
(5, 4, 400.00, '2025-01-15', 'Cash', 'Posted', 'CASH-1782'),
(6, 5, 180.00, '2025-01-18', 'Credit Card', 'Posted', 'CC-4420'),
(7, 6, 450.00, '2025-01-21', 'Insurance', 'Pending', 'INS-5523'),
(8, 7, 95.00, '2025-01-22', 'Credit Card', 'Reversed', 'CC-4421'),
(9, 8, 450.00, '2025-01-25', 'Credit Card', 'Scheduled', 'CC-4422'),
(10, 9, 1250.00, '2025-01-26', 'Insurance', 'Posted', 'INS-5524'),
(11, 10, 350.00, '2025-01-28', 'Credit Card', 'Posted', 'CC-4423');
