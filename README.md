# 🧠 Brain Research Management System

A comprehensive **MySQL-based Database Management System (DBMS)** project designed to efficiently manage brain research laboratories, researchers, subjects, neurological diseases, brain scans, experiments, and neural connections. The project demonstrates advanced database design principles and SQL programming concepts through a realistic healthcare research scenario.

---

## 📌 Project Overview

The Brain Research Management System provides a centralized platform for managing brain research data. It enables research laboratories to store and analyze information related to subjects, neurological disorders, experiments, brain scans, researchers, and neural connectivity.

The database is designed following relational database principles and is normalized up to **BCNF (Boyce-Codd Normal Form)** to minimize redundancy and maintain data integrity.

---

## 🚀 Features

- 🏥 Manage multiple research laboratories
- 👨‍🔬 Maintain researcher information
- 👤 Store subject details and medical history
- 🧠 Record neurological diseases
- 🔬 Manage brain scan records
- 📊 Track research experiments
- 🔗 Maintain neural connection information
- 📈 Generate analytical reports using SQL
- ⚡ Improve query performance using indexes
- 🔄 Ensure consistency using transactions
- 📝 Automatic audit logging using triggers

---

# 🗂 Database Schema

The project consists of **13+ interconnected tables**.

| Table | Description |
|--------|-------------|
| Research_Lab | Stores research laboratory information |
| Researcher | Stores researcher details |
| Subject | Stores participant information |
| Disease | Stores neurological disease information |
| Subject_Disease | Maps subjects to diseases |
| Experiment | Stores research experiments |
| Participation | Maps subjects to experiments |
| Brain_Scan | Stores brain scan records |
| Brain_Region | Stores brain region information |
| Scan_Region | Maps scans to brain regions |
| Works_On | Maps researchers to experiments |
| Neural_Connection | Stores neural connectivity data |
| Scan_Log | Stores trigger-generated audit logs |

---

# 📚 SQL Concepts Implemented

### Database Design

- Relational Database Design
- ER Diagram
- Functional Dependencies
- BCNF Normalization

### SQL

- DDL
- DML
- DCL (basic concepts)
- TCL

### Constraints

- Primary Key
- Foreign Key
- Unique
- Check
- Default
- Auto Increment

### SQL Queries

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- Aggregate Functions
- DISTINCT
- LIKE
- BETWEEN
- LIMIT

### Advanced SQL

- INNER JOIN
- LEFT JOIN
- Subqueries
- Correlated Queries
- Aggregate Analysis

### Database Programming

- Views
- Stored Procedures
- User Defined Functions
- Triggers

### Performance

- Indexing

### Transactions

- START TRANSACTION
- COMMIT
- ROLLBACK
- SAVEPOINT

---

# 📂 Project Structure

```
Brain-Research-Management-System
│
├── SQL
│   ├── 01_Create_Database.sql
│   ├── 02_Create_Tables.sql
│   ├── 03_Insert_Data.sql
│   ├── 04_Constraints.sql
│   ├── 05_Basic_Queries.sql
│   ├── 06_Advanced_Queries.sql
│   ├── 07_Views.sql
│   ├── 08_Stored_Procedures.sql
│   ├── 09_Functions.sql
│   ├── 10_Triggers.sql
│   ├── 11_Transactions.sql
│   └── 12_Indexes.sql
│
├── Documentation
│
├── ER_Diagram
│
├── Screenshots
│
└── README.md
```

---

# 🧩 Entity Relationship Diagram

> The complete ER Diagram is available in the **ER_Diagram** folder.

![ER Diagram](ER_Diagram/er_diagram.png)

---

# 📷 Project Screenshots

## Database Schema

_Add screenshot here_

```
Screenshots/schema.png
```

---

## Sample Query Execution

_Add screenshot here_

```
Screenshots/query_output.png
```

---

## Trigger Execution

_Add screenshot here_

```
Screenshots/trigger_output.png
```

---

## Stored Procedure Execution

_Add screenshot here_

```
Screenshots/procedure_output.png
```

---

# 🛠 Technologies Used

- MySQL
- SQL
- MySQL Workbench

---

# ▶️ How to Run the Project

1. Clone the repository.

```
git clone https://github.com/yourusername/Brain-Research-Management-System.git
```

2. Open MySQL Workbench.

3. Execute the SQL files in the following order:

```
01_Create_Database.sql
02_Create_Tables.sql
03_Insert_Data.sql
04_Constraints.sql
05_Basic_Queries.sql
06_Advanced_Queries.sql
07_Views.sql
08_Stored_Procedures.sql
09_Functions.sql
10_Triggers.sql
11_Transactions.sql
12_Indexes.sql
```

---

# 📈 Learning Outcomes

Through this project, I gained practical experience in:

- Database Design
- Relational Database Modeling
- Normalization (BCNF)
- SQL Programming
- Advanced SQL Queries
- Database Optimization
- Transaction Management
- Trigger-Based Audit Logging
- Stored Procedures and Functions

---

# 🔮 Future Enhancements

- User Authentication
- Role-Based Access Control
- Dashboard Integration
- Data Visualization
- REST API using Spring Boot
- Web-based Interface
- Performance Benchmarking
- Machine Learning Integration for Brain Scan Analysis

---

# 👩‍💻 Author

**Heer Patel**

B.Tech Computer Science Student

---

