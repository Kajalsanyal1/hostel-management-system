USE HostelDB;

INSERT INTO Student VALUES
(1, 'Rahul', 'Male', '9876543210', 'BCA'),
(2, 'Anita', 'Female', '9123456780', 'BBA'),
(3, 'Aman', 'Male', '9988776655', 'BTech');

INSERT INTO Room VALUES
(101, 2, 0, 'AC'),
(102, 3, 0, 'Non-AC'),
(103, 2, 0, 'AC');

INSERT INTO Allocation VALUES
(1, 1, 101, '2024-01-10'),
(2, 2, 101, '2024-01-12'),
(3, 3, 102, '2024-02-01');

INSERT INTO Fees VALUES
(1, 1, 5000, '2024-03-01', 'Paid'),
(2, 2, 5000, '2024-03-01', 'Pending'),
(3, 3, 6000, '2024-03-05', 'Paid');

INSERT INTO Complaint VALUES
(1, 1, 'Water issue', 'Pending', '2024-03-02'),
(2, 2, 'Electricity issue', 'Resolved', '2024-03-03');

INSERT INTO Visitor VALUES
(1, 1, 'Rohit', '2024-03-10 18:00:00', '2024-03-10 20:00:00'),
(2, 2, 'Sita', '2024-03-11 17:00:00', '2024-03-11 19:30:00');