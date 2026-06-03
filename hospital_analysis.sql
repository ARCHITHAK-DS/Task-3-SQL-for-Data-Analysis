-- ============================================================
--   HOSPITAL MANAGEMENT SYSTEM - SQL ANALYSIS
--   Dataset: Patients, Doctors, Appointments, Treatments, Billing
--   Tool: SQLite
-- ============================================================


-- ============================================================
-- SECTION 0: SETUP (Run these before every session)
-- ============================================================

.headers on
.mode column


-- ============================================================
-- SECTION 1: SELECT, WHERE, ORDER BY, GROUP BY
-- ============================================================

-- Q1: List female patients registered after 2022
SELECT first_name, last_name, date_of_birth, insurance_provider
FROM patients
WHERE gender = 'F' AND registration_date > '2022-01-01'
ORDER BY registration_date DESC;


-- Q2: Count total appointments per status
SELECT status, COUNT(*) AS total_appointments
FROM appointments
GROUP BY status
ORDER BY total_appointments DESC;


-- Q3: Number of appointments per doctor (most busy first)
SELECT doctor_id, COUNT(*) AS total_appointments
FROM appointments
GROUP BY doctor_id
ORDER BY total_appointments DESC;

-- ============================================================
-- SECTION 2: JOINS (INNER, LEFT, RIGHT simulated)
-- ============================================================


-- Q4: INNER JOIN - Appointment details with patient names
SELECT
    a.appointment_id,
    p.first_name || ' ' || p.last_name AS patient_name,
    a.appointment_date,
    a.appointment_time,
    a.reason_for_visit,
    a.status
FROM appointments a
INNER JOIN patients p ON a.patient_id = p.patient_id
ORDER BY a.appointment_date DESC LIMIT 2;

-- Q5: LEFT JOIN - Patients with NO appointments at all
SELECT
    p.patient_id,
    p.first_name || ' ' || p.last_name AS patient_name,
    p.registration_date
FROM patients p
LEFT JOIN appointments a ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL LIMIT 2;

-- Q6: RIGHT JOIN (simulated using LEFT JOIN in SQLite)
-- All doctors including those with no appointments
SELECT
    d.first_name || ' ' || d.last_name AS doctor_name,
    d.specialization,
    a.appointment_id,
    a.appointment_date
FROM appointments a
RIGHT JOIN doctors d ON a.doctor_id = d.doctor_id
ORDER BY d.last_name LIMIT 2;

-- ============================================================
-- SECTION 3: SUBQUERIES
-- ============================================================

-- Q7: Patients with pending payments
SELECT first_name, last_name, contact_number
FROM patients
WHERE patient_id IN (
    SELECT patient_id FROM billing
    WHERE payment_status = 'Pending'
LIMIT 3);

-- Q8: Treatments linked to completed appointments only
SELECT treatment_id, treatment_type, cost
FROM treatments
WHERE appointment_id IN (
    SELECT appointment_id FROM appointments
    WHERE status = 'Completed'
LIMIT 3);

-- Q9: Doctors who have more than 5 appointments
SELECT first_name, last_name, specialization
FROM doctors
WHERE doctor_id IN (
    SELECT doctor_id
    FROM appointments
    GROUP BY doctor_id
    HAVING COUNT(*) > 5
LIMIT 3);

-- ============================================================
-- SECTION 4: AGGREGATE FUNCTIONS (SUM, AVG, COUNT, MAX, MIN)
-- ============================================================

-- Q10: Total revenue, average bill, min and max bill
SELECT
    COUNT(*) AS total_bills,
    SUM(amount) AS total_revenue,
    ROUND(AVG(amount), 2) AS avg_bill,
    MIN(amount) AS min_bill,
    MAX(amount) AS max_bill
FROM billing;


-- Q11: Revenue breakdown by payment method
SELECT
    payment_method,
    COUNT(*) AS num_transactions,
    SUM(amount) AS total_collected,
    ROUND(AVG(amount), 2) AS avg_per_transaction
FROM billing
GROUP BY payment_method
ORDER BY total_collected DESC;


-- Q12: Billing summary by payment status
SELECT
    payment_status,
    COUNT(*) AS count,
    SUM(amount) AS total_amount
FROM billing
GROUP BY payment_status;

-- ============================================================
-- SECTION 5: VIEWS
-- ============================================================

-- View 1: Patient billing summary
CREATE VIEW IF NOT EXISTS vw_patient_billing AS
SELECT
    p.patient_id,
    p.first_name || ' ' || p.last_name AS patient_name,
    p.gender,
    p.insurance_provider,
    COUNT(b.bill_id) AS total_bills,
    SUM(b.amount) AS total_billed,
    ROUND(AVG(b.amount), 2) AS avg_bill
FROM patients p
LEFT JOIN billing b ON p.patient_id = b.patient_id
GROUP BY p.patient_id;

-- Use the view
SELECT * FROM vw_patient_billing ORDER BY total_billed DESC LIMIT 2;

-- View 2: Treatment and billing combined
CREATE VIEW IF NOT EXISTS vw_treatment_billing AS
SELECT
    t.treatment_id,
    t.treatment_type,
    t.description,
    t.cost AS treatment_cost,
    t.treatment_date,
    b.amount AS billed_amount,
    b.payment_method,
    b.payment_status
FROM treatments t
INNER JOIN billing b ON t.treatment_id = b.treatment_id;

-- Use the view
SELECT * FROM vw_treatment_billing WHERE payment_status = 'Paid' LIMIT 2;

-- ============================================================
-- SECTION 6: INDEXES (Query Optimization)
-- ============================================================

-- Index on appointments foreign keys
CREATE INDEX IF NOT EXISTS idx_appt_patient   ON appointments(patient_id);
CREATE INDEX IF NOT EXISTS idx_appt_doctor    ON appointments(doctor_id);

-- Index on billing foreign keys
CREATE INDEX IF NOT EXISTS idx_bill_patient   ON billing(patient_id);
CREATE INDEX IF NOT EXISTS idx_bill_treatment ON billing(treatment_id);

-- Index on treatments foreign key
CREATE INDEX IF NOT EXISTS idx_treat_appt     ON treatments(appointment_id);

-- Index for frequent filter columns
CREATE INDEX IF NOT EXISTS idx_appt_status    ON appointments(status);
CREATE INDEX IF NOT EXISTS idx_bill_status    ON billing(payment_status);
CREATE INDEX IF NOT EXISTS idx_bill_method    ON billing(payment_method);

-- Verify indexes were created
SELECT name, tbl_name FROM sqlite_master WHERE type = 'index';


-- ============================================================
-- BONUS: INTERESTING ANALYSIS QUERIES
-- ============================================================

-- Most common reasons for hospital visits
SELECT reason_for_visit, COUNT(*) AS frequency
FROM appointments
GROUP BY reason_for_visit
ORDER BY frequency DESC
LIMIT 10;


-- Insurance providers with highest total billing
SELECT
    p.insurance_provider,
    COUNT(DISTINCT p.patient_id) AS num_patients,
    SUM(b.amount) AS total_billed
FROM patients p
JOIN billing b ON p.patient_id = b.patient_id
GROUP BY p.insurance_provider
ORDER BY total_billed DESC LIMIT 5;


-- Monthly appointment trend
SELECT
    SUBSTR(appointment_date, 1, 7) AS month,
    COUNT(*) AS total_appointments
FROM appointments
GROUP BY month
ORDER BY month LIMIT 5;


-- ============================================================
-- END OF ANALYSIS
-- ============================================================
