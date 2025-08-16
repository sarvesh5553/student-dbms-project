# 🎓 Student Database Management System — Pro Edition (SQL)

A complete, production-style **Student DBMS** using **MySQL 8+**.

## ✨ Highlights
- Clean relational schema with constraints & indexes
- Views for common analytics
- Stored procedures, functions, and triggers
- Window functions (Top N per group)
- Audit tables for change tracking
- ER Diagram image included
- Ready-to-run seed data
- Professional reports pack

## 🧱 Tech
- MySQL 8+ (tested with ANSI SQL where possible)
- SQL: DDL, DML, Views, Procedures, Functions, Triggers, Window Functions

## 🚀 How to Run (MySQL)
```sql
SOURCE schema.sql;
SOURCE data.sql;
SOURCE functions.sql;
SOURCE procedures_triggers.sql;
SOURCE views.sql;
SOURCE queries.sql;           -- try useful queries
SOURCE report_queries.sql;    -- extra reports
```

## 📐 ER Diagram
![ER](er_diagram.png)

## 📁 Files
- `schema.sql` — tables, constraints, indexes
- `data.sql` — sample records
- `functions.sql` — `fn_grade(m)`
- `procedures_triggers.sql` — procedures + triggers + audit
- `views.sql` — analytics views
- `queries.sql` — quick queries & demos
- `report_queries.sql` — reporting queries
- `er_diagram.png` — generated ER diagram
- `LICENSE` — MIT license

## ✅ Notes
- Requires MySQL 8+ for `CHECK`, `WINDOW FUNCTIONS`, `GENERATED COLUMNS/ENUM`.
- If using PostgreSQL, adapt `DELIMITER`, `ENUM`, and date functions accordingly.

---
If this helps, consider ⭐ starring your GitHub repo!
