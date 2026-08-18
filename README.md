# Healthcare Analytics DB — MySQL

A healthcare database project built with **MySQL** to demonstrate relational database design, SQL querying, data analysis, joins, aggregations, views, CTEs, window functions, triggers, DML, and DDL operations.

##  Project Overview

**Healthcare Analytics DB** is a structured healthcare management database containing information about departments, doctors, patients, appointments, billing, and medications.

The project includes:

* A complete healthcare database schema
* Relational tables with primary and foreign keys
* Constraints and indexes
* Sample healthcare data
* Analytical SQL queries
* Revenue and billing analysis
* Doctor and patient analysis
* A SQL assessment covering practical SQL concepts
* Advanced SQL features including CTEs, window functions, views, and triggers

##  Database Structure

The `Healthcare_Analytics_DB` database contains **6 main tables**:

| Table          | Description                                                                                      |
| -------------- | ------------------------------------------------------------------------------------------------ |
| `departments`  | Hospital departments, locations, staffing, budgets, and department heads                         |
| `doctors`      | Doctor details, specialization, experience, department, fees, and employment status              |
| `patients`     | Patient demographics, blood groups, contact details, admission information, and assigned doctors |
| `appointments` | Patient appointments, doctors, departments, diagnoses, status, and follow-up information         |
| `bills`        | Patient billing information, discounts, insurance, payment modes, and payment status             |
| `medications`  | Prescribed medications, dosage, frequency, treatment dates, and prescription status              |

##  Dataset

The database contains sample records across the healthcare system:

* **25 Departments**
* **300 Doctors**
* **500 Patients**
* **500 Appointments**
* **500 Bills**
* **500 Medications**

The data covers multiple Indian cities and healthcare specializations.

##  Database Relationships

The database uses foreign-key relationships to connect the major entities.

```text
Departments
     │
     └── Doctors
           │
           ├── Patients
           │
           ├── Appointments
           │       │
           │       ├── Bills
           │       │
           │       └── Medications
           │
           └── Bills
```

Key relationships include:

* Doctors → Departments
* Patients → Doctors
* Appointments → Patients
* Appointments → Doctors
* Appointments → Departments
* Bills → Appointments
* Bills → Patients
* Bills → Doctors
* Medications → Appointments
* Medications → Patients
* Medications → Doctors

##  SQL Concepts Demonstrated

This project demonstrates practical SQL skills including:

### Database & Table Design

* `CREATE DATABASE`
* `CREATE TABLE`
* Primary Keys
* Foreign Keys
* `AUTO_INCREMENT`
* `NOT NULL`
* `UNIQUE`
* `CHECK`
* `ENUM`
* Database constraints
* Indexes

### Data Retrieval & Filtering

* `SELECT`
* `WHERE`
* `LOWER()`
* `LIKE`
* `LIMIT`
* Sorting with `ORDER BY`

### Aggregation

* `COUNT()`
* `SUM()`
* `GROUP BY`
* Aggregated revenue analysis

### Joins

* `INNER JOIN`
* `LEFT JOIN`
* Multiple-table joins

### Advanced SQL

* Views
* Common Table Expressions (CTEs)
* Window functions
* `DENSE_RANK()`
* `PARTITION BY`

### Data Modification

* `UPDATE`
* Conditional updates
* Data verification before and after updates

### Database Automation

* `BEFORE INSERT` trigger
* Conditional trigger logic

### DDL Practice

The assessment also demonstrates creating a separate training database:

`Hospital_Training_DB`

with:

* `test_doctors`
* `test_patients`

and verifies their relationship using a `JOIN`.

##  SQL Analysis Performed

The SQL assessment file contains practical questions covering:

1. Finding patients from a specific city
2. Identifying active doctors with more than 10 years of experience
3. Counting patients treated by each doctor
4. Analyzing paid bills by payment mode
5. Finding the top 5 departments by paid revenue
6. Creating a doctor revenue view
7. Finding patients with the highest total paid amounts
8. Finding medications prescribed by doctors in departments containing `"ology"`
9. Ranking top-earning patients within each city using `DENSE_RANK()`
10. Updating discounts for pending bills
11. Finding doctors with more than 8 appointments using a CTE
12. Creating a trigger and a separate training database using DDL

##  Repository Structure

```text
Healthcare-Analytics-DB/
│
├── README.md
│
├── Healthcare_Analytics_DB.sql
│
└── AnushkaPatil_SQL_EXAM.sql
```

### `Healthcare_Analytics_DB.sql`

Contains:

* Database creation
* Table definitions
* Constraints
* Indexes
* Sample data

### `AnushkaPatil_SQL_EXAM.sql`

Contains practical SQL assessment solutions demonstrating:

* Filtering
* Aggregations
* Joins
* Views
* CTEs
* Window functions
* Updates
* Triggers
* DDL
* Foreign-key relationships

##  How to Run the Project

### Prerequisites

* MySQL Server
* MySQL Workbench or another MySQL-compatible SQL client

### Step 1 — Create the Healthcare Database

Open:

```text
Healthcare_Analytics_DB.sql
```

and execute the script.

The script creates:

```sql
Healthcare_Analytics_DB
```

along with all required tables, relationships, indexes, and sample data.

### Step 2 — Run the SQL Assessment

After creating the healthcare database, open:

```text
AnushkaPatil_SQL_EXAM.sql
```

The script begins by selecting:

```sql
USE Healthcare_Analytics_DB;
```

You can then execute the assessment queries individually.

> **Note:** Some statements modify database data, such as the `UPDATE` in Q10 and the trigger creation in Q11. Review the statements before executing them on a production database.

##  Key Learning Outcomes

Through this project, I practiced:

* Designing relational database structures
* Establishing relationships using primary and foreign keys
* Writing SQL queries for healthcare data analysis
* Performing aggregation and revenue analysis
* Using multiple-table joins
* Creating reusable SQL views
* Writing CTE-based analytical queries
* Applying window functions for ranking
* Performing controlled data updates
* Creating database triggers
* Working with DDL and DML operations
* Validating relationships between tables

##  Technologies Used

* **MySQL**
* **SQL**
* **MySQL Workbench**

##  Project Purpose

This project was created to strengthen practical SQL and database-management skills through a healthcare-focused relational database.

It demonstrates how SQL can be used to analyze:

* Patient information
* Doctor performance
* Appointments
* Department activity
* Healthcare revenue
* Billing and payment status
* Medication records

## 👩‍💻 Author

**Anushka Patil**

Aspiring Data Analyst | SQL & Data Analytics

---

If you found this project useful, feel free to explore the SQL scripts and the different analytical queries implemented in the project.
