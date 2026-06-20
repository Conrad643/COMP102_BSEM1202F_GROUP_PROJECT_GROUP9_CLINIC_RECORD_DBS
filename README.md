# Public Health Clinic Records System
**Project Title:** Design and Implementation of a Public Service Database System Using MySQL
**Option:** Public Health Clinic Records System
**SDG:** 3 – Good Health and Well-being

---

##  Project Overview
This system is designed to efficiently manage patient information, doctor details, appointments, and medical records for a public health clinic in Sierra Leone. It follows the database models (CDM, LDM, PDM) designed in Assignment 1 and is fully implemented using MySQL.

---

## Objectives
1. Refine and implement the Physical Data Model
2. Create database and tables with correct data types and constraints
3. Set primary keys, foreign keys, and relationships
4. Insert, update, and delete records
5. Write queries for filtering, sorting, and data analysis
6. Implement basic user access control
7. Document and justify design decisions

---

##  Database Structure
Database Name: `ClinicRecordDB`

| Table Name         | Purpose                                      |
|--------------------|----------------------------------------------|
| `Doctors`          | Stores doctor details and specialization     |
| `Patients`         | Stores patient personal and contact info     |
| `Appointments`     | Tracks scheduled and completed visits        |
| `Medical_Records`  | Stores diagnosis, treatment, and prescriptions |

---

## How to Run
1. Open MySQL Workbench / Command Line / phpMyAdmin
2. Run the SQL script: `BSEM1202F_Group9.sql`
3. Verify creation with:
   ```sql
   USE ClinicRecordDB;
   SHOW TABLES;
