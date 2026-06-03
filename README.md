# 🏥 Hospital Management System — SQL Data Analysis

![SQL](https://img.shields.io/badge/SQL-SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-2ea44f?style=for-the-badge)
![Dataset](https://img.shields.io/badge/Dataset-Kaggle-20BEFF?style=for-the-badge&logo=kaggle&logoColor=white)

---

## 📌 Project Overview

This project demonstrates **SQL-based data analysis** on a simulated Hospital Management System dataset. Using **SQLite via Command Prompt**, structured queries were written to extract meaningful insights from patient records, doctor profiles, appointment logs, treatment data, and billing information.

The analysis covers all core SQL concepts — SELECT, WHERE, GROUP BY, JOINs, Subqueries, Aggregate Functions, Views, and Indexes.

---

## 🗂️ Dataset

**Source:** [Hospital Management Dataset — Kaggle](https://www.kaggle.com/datasets/kanakbaghel/hospital-management-dataset?select=appointments.csv)

A synthetic, multi-table dataset simulating a real hospital management system. No real patient information is included.

| File | Description | Key Columns |
|------|-------------|-------------|
| `patients.csv` | Patient demographics & insurance info | `patient_id`, `gender`, `date_of_birth`, `insurance_provider` |
| `doctors.csv` | Doctor profiles & specializations | `doctor_id`, `specialization`, `years_experience`, `hospital_branch` |
| `appointments.csv` | Appointment records & statuses | `appointment_id`, `patient_id`, `doctor_id`, `status` |
| `treatments.csv` | Treatment types & costs | `treatment_id`, `appointment_id`, `treatment_type`, `cost` |
| `billing.csv` | Billing & payment records | `bill_id`, `patient_id`, `treatment_id`, `amount`, `payment_status` |

---

## 🛠️ Tools & Environment

| Tool | Purpose |
|------|---------|
| **SQLite 3** | Database engine |
| **CMD (Windows)** | Query execution |

---

## 📁 Project Structure

```
hospital-sql-analysis/
│
├── Datasets/
│   ├── patients.csv
│   ├── doctors.csv
|   ├── hospital_management.db
│   ├── appointments.csv
│   ├── treatments.csv
│   └── billing.csv
│
├── screenshots/
│   ├── database creation.png
|   ├── importing of files.png
|   ├── table creation.png
|   ├── section 1.png   --- Q1,Q2,Q3
│   ├── section 2.png   --- Q4,Q5,Q6
│   ├── section 3.png   --- Q7,Q8,Q9
│   ├── section 4.png   --- Q10,Q11,12
│   ├── section 5.png   --- V1,V2
│   ├── section 6.png   --- Indexes
│   └── section 7.png   --- Bonus Query
│
├── README.md
└── hospital_analysis.sql
```

---

## 🔍 SQL Queries Overview

| # | Query Description | Concepts Used |
|---|-------------------|---------------|
| Q1 | Female patients registered after 2022, sorted by registration date | SELECT, WHERE, ORDER BY |
| Q2 | Total appointments grouped by status | GROUP BY, COUNT |
| Q3 | Appointment count per doctor — busiest first | GROUP BY, COUNT, ORDER BY |
| Q4 | Appointment details with patient full names | INNER JOIN |
| Q5 | Patients who have no appointments at all | LEFT JOIN, WHERE NULL |
| Q6 | All doctors including those with no appointments | RIGHT JOIN (simulated) |
| Q7 | Patients with pending payments | Subquery with IN |
| Q8 | Treatments linked to completed appointments only | Subquery with IN |
| Q9 | Doctors with more than 5 appointments | Subquery with HAVING |
| Q10 | Overall billing summary — total, average, min, max | SUM, AVG, MIN, MAX, COUNT |
| Q11 | Revenue breakdown by payment method | GROUP BY, SUM, AVG |
| Q12 | Billing count and total amount by payment status | GROUP BY, SUM, COUNT |
| V1 | `vw_patient_billing` — patient billing summary view | CREATE VIEW, LEFT JOIN, Aggregates |
| V2 | `vw_treatment_billing` — treatment and billing combined view | CREATE VIEW, INNER JOIN |
| B1 | Most common reasons for hospital visits (Top 10) | GROUP BY, COUNT, ORDER BY |
| B2 | Insurance providers with highest total billing (Top 5) | JOIN, SUM, GROUP BY |
| B3 | Monthly appointment trend | SUBSTR, GROUP BY, COUNT |

---

## ▶️ How to Run

### Step 1 — Open SQLite with the database
```cmd
cd C:\sqlite
sqlite3 hospital.db
```

### Step 2 — Set display formatting
```sql
.headers on
.mode column
```

### Step 3 — Run the analysis file
```sql
.read hospital_analysis.sql
```

### Step 4 — Verify tables loaded
```sql
.tables
SELECT COUNT(*) FROM patients;
```

---

## 🎓 Learning Outcomes

- ✅ Used SELECT, WHERE, ORDER BY, GROUP BY to filter and sort data
- ✅ Applied INNER JOIN, LEFT JOIN, and RIGHT JOIN across multiple tables
- ✅ Wrote subqueries using IN, HAVING, and nested SELECT
- ✅ Used aggregate functions: SUM, AVG, COUNT, MIN, MAX
- ✅ Created 2 reusable VIEWs for billing and treatment analysis
- ✅ Optimized queries using 8 strategic INDEXes on foreign keys and filter columns
- ✅ Wrote 3 bonus analytical queries for real-world insights

---

