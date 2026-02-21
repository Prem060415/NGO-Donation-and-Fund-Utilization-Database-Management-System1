# NGO Management Database

A MySQL-based relational database system for managing NGO operations including donor tracking, project management, donation records, fund utilization, and user authentication.

---

## Table of Contents

- [Overview](#overview)
- [Database Schema](#database-schema)
- [Setup Instructions](#setup-instructions)
- [Sample Data](#sample-data)
- [Queries & Features](#queries--features)
- [Views](#views)
- [Transactions](#transactions)

---

## Overview

The **NGO Management Database** is designed to help non-governmental organizations efficiently track donors, manage projects, record donations, monitor fund utilization, and control system access through role-based users.

---

## Database Schema

The database consists of **5 tables**:

### Donor
Stores information about individuals who contribute to the NGO.

| Column     | Type          | Description              |
|------------|---------------|--------------------------|
| donor_id   | INT (PK, AI)  | Unique donor identifier  |
| name       | VARCHAR(100)  | Full name of donor       |
| email      | VARCHAR(100)  | Unique email address     |
| phone      | VARCHAR(15)   | Contact number           |
| address    | TEXT          | Residential address      |

---

### Project
Tracks NGO projects along with their timelines and budgets.

| Column           | Type           | Description                 |
|------------------|----------------|-----------------------------|
| project_id       | INT (PK, AI)   | Unique project identifier   |
| project_name     | VARCHAR(100)   | Name of the project         |
| start_date       | DATE           | Project start date          |
| end_date         | DATE           | Project end date            |
| allocated_budget | DECIMAL(15,2)  | Total budget allocated      |

---

### Donation
Records each donation made by a donor.

| Column        | Type                          | Description                        |
|---------------|-------------------------------|------------------------------------|
| donation_id   | INT (PK, AI)                  | Unique donation identifier         |
| donor_id      | INT (FK → Donor)              | Reference to the donor             |
| amount        | DECIMAL(15,2)                 | Donation amount                    |
| donation_date | DATE                          | Date of donation                   |
| payment_mode  | ENUM('Cash','Online','Cheque')| Mode of payment                    |

> **Foreign Key:** `donor_id` references `Donor(donor_id)` with `ON DELETE CASCADE`.

---

### Fund_Utilization
Tracks how project funds are spent.

| Column           | Type             | Description                      |
|------------------|------------------|----------------------------------|
| utilization_id   | INT (PK, AI)     | Unique utilization identifier    |
| project_id       | INT (FK → Project)| Reference to the project        |
| amount_used      | DECIMAL(15,2)    | Amount spent                     |
| utilization_date | DATE             | Date of expenditure              |
| description      | TEXT             | Details of expenditure           |

> **Foreign Key:** `project_id` references `Project(project_id)` with `ON DELETE CASCADE`.

---

### NGO_User
Manages system users with role-based access control.

| Column    | Type                    | Description                    |
|-----------|-------------------------|--------------------------------|
| user_id   | INT (PK, AI)            | Unique user identifier         |
| username  | VARCHAR(50)             | Unique login username          |
| password  | VARCHAR(255)            | Hashed/plain password          |
| role      | ENUM('Admin','Staff')   | User role                      |

---

## Setup Instructions

### Prerequisites
- MySQL Server 5.7+ or MariaDB

### Steps

1. **Create and select the database:**
   ```sql
   CREATE DATABASE NGO_Management;
   USE NGO_Management;
   ```

2. **Create the tables** in the following order (to respect foreign key constraints):
   - `Donor`
   - `Project`
   - `Donation`
   - `Fund_Utilization`
   - `NGO_User`

3. **Insert sample data** as provided in the `Data Insertion` section.

4. **Create views** for summary reporting.

---

## Sample Data

### Donors
| Name          | Email                  | City       |
|---------------|------------------------|------------|
| Prem Lavania  | prem@example.com       | Mumbai     |
| Sahil Shukla  | sahil@example.com      | Thane      |
| Aditi Sharma  | aditi@example.com      | Delhi      |
| Rohit Mehta   | rohit@example.com      | Pune       |
| Neha Verma    | neha@example.com       | Bangalore  |

### Projects
| Project Name               | Budget (₹)   |
|----------------------------|--------------|
| Education for All          | 5,00,000.00  |
| Clean Water Initiative     | 2,00,000.00  |
| Healthcare Support Program | 3,00,000.00  |

### NGO Users
| Username | Role  |
|----------|-------|
| admin1   | Admin |
| staff1   | Staff |

---

## Queries & Features

### Total Donations Per Donor (> ₹3000)
Uses `GROUP BY` and `HAVING` to identify high-value donors:

```sql
SELECT donor_id, SUM(amount) AS total_donated
FROM Donation
GROUP BY donor_id
HAVING SUM(amount) > 3000;
```

---

## Views

### Project_Summary View
Summarizes total funds utilized per project:

```sql
CREATE VIEW Project_Summary AS
SELECT
    p.project_name,
    SUM(f.amount_used) AS total_utilized
FROM Project p
JOIN Fund_Utilization f ON p.project_id = f.project_id
GROUP BY p.project_name;
```

**Usage:**
```sql
SELECT * FROM Project_Summary;
```

---

## Transactions

### Committing a Donation
```sql
START TRANSACTION;

INSERT INTO Donation (donor_id, amount, donation_date, payment_mode)
VALUES (3, 1000.00, '2025-02-25', 'Online');

COMMIT;
```

### Rolling Back Erroneous Fund Utilization
```sql
START TRANSACTION;

INSERT INTO Fund_Utilization (project_id, amount_used, utilization_date, description)
VALUES (1, 999999.00, '2025-03-20', 'Test excessive utilization');

ROLLBACK;
```

Transactions ensure **data integrity** — the `ROLLBACK` above prevents invalid fund utilization entries from being permanently saved.

---

## Entity Relationships

```
Donor ─────< Donation
Project ────< Fund_Utilization
NGO_User (standalone - for authentication)
```

---

## Notes

- Passwords in `NGO_User` should be stored as hashed values in production (e.g., using bcrypt).
- `ON DELETE CASCADE` ensures that deleting a donor or project automatically removes their associated donations or fund utilization records.
- The `ENUM` type for `payment_mode` and `role` enforces data consistency at the database level.
