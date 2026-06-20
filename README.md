# Smart Hostel Management System

A relational database project built using MySQL to manage hostel operations — student records, room allocation, fee tracking, complaint handling, and visitor monitoring.

## Overview

This project was developed to apply core DBMS concepts in a real-world scenario. It models a hostel's daily operations using normalized relational tables, automated triggers, views for reporting, and stored procedures for common administrative tasks.

## Features

- Student record management
- Room allocation with automatic occupancy tracking (via triggers)
- Fee tracking with payment status
- Complaint logging and resolution status
- Visitor entry/exit tracking
- Stored procedures for adding students and checking room availability
- Views for quick access to pending fees and student-room mapping

## Tech Stack

- **Database:** MySQL
- **Tools:** MySQL Workbench

## Database Schema

The system consists of 6 tables:

- `Student` — stores student details
- `Room` — stores room details and current occupancy
- `Allocation` — maps students to rooms
- `Fees` — tracks fee payments
- `Complaint` — logs student complaints
- `Visitor` — logs visitor entries/exits

### ER Diagram

![ER Diagram](screenshots/ER_diagram.png)

## Key Highlights

- **Triggers:** Automatically update room occupancy when a student is allocated or removed from a room.
- **Views:** `PendingFeesView` and `StudentRoomView` simplify common reporting queries.
- **Stored Procedures:** `AddStudent` and `AvailableRooms` automate repetitive admin tasks.
- **20+ SQL Queries:** Covering joins, subqueries, aggregations, and grouping for real-world reporting needs (e.g., students with pending fees, room with maximum occupancy, complaint frequency).

## Sample Output

**All Students:**
![Students](screenshots/All_students.png)

**Pending Fees:**
![Pending Fees](screenshots/pending_fees.png)

## How to Run

1. Open MySQL Workbench (or any MySQL client).
2. Run `Database/schema.sql` to create the database and tables.
3. Run `Database/data.sql` to insert sample data.
4. Run `Database/triggers.sql` to set up triggers.
5. Run `Database/views.sql` to create views.
6. Run `Database/procedures.sql` to create stored procedures.
7. Run any query from `Database/queries.sql` to explore the data.

## Project Structure

```
hostel-management-system/
├── Database/
│   ├── schema.sql
│   ├── data.sql
│   ├── triggers.sql
│   ├── views.sql
│   ├── procedures.sql
│   └── queries.sql
└── screenshots/
    ├── ER_diagram.png
    ├── All_students.png
    ├── fee_status.png
    └── pending_fees.png
```

## Author 
Kajal Devi
