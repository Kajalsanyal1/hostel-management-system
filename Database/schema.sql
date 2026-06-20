
CREATE DATABASE IF NOT EXISTS HostelDB;
USE HostelDB;

-- Student Table
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    gender VARCHAR(10),
    phone VARCHAR(15) UNIQUE,
    course VARCHAR(50)
);

-- Room Table
CREATE TABLE Room (
    room_id INT PRIMARY KEY,
    capacity INT,
    occupied INT DEFAULT 0,
    type VARCHAR(20)
);

-- Allocation Table
CREATE TABLE Allocation (
    allocation_id INT PRIMARY KEY,
    student_id INT,
    room_id INT,
    date_of_join DATE,
    FOREIGN KEY (student_id) REFERENCES Student(student_id) ON DELETE CASCADE,
    FOREIGN KEY (room_id) REFERENCES Room(room_id) ON DELETE CASCADE
);

-- Fees Table
CREATE TABLE Fees (
    fee_id INT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(10,2) CHECK (amount > 0),
    due_date DATE,
    status VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES Student(student_id) ON DELETE CASCADE
);

-- Complaint Table
CREATE TABLE Complaint (
    complaint_id INT PRIMARY KEY,
    student_id INT,
    description VARCHAR(100),
    status VARCHAR(20),
    date DATE,
    FOREIGN KEY (student_id) REFERENCES Student(student_id) ON DELETE CASCADE
);

-- Visitor Table
CREATE TABLE Visitor (
    visitor_id INT PRIMARY KEY,
    student_id INT,
    visitor_name VARCHAR(50),
    entry_time DATETIME,
    exit_time DATETIME,
    FOREIGN KEY (student_id) REFERENCES Student(student_id) ON DELETE CASCADE
);