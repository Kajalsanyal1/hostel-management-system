USE HostelDB;

CREATE VIEW StudentRoomView AS
SELECT s.name, r.room_id, r.type
FROM Student s
JOIN Allocation a ON s.student_id = a.student_id
JOIN Room r ON a.room_id = r.room_id;

CREATE VIEW PendingFeesView AS
SELECT s.name, f.amount, f.due_date
FROM Student s
JOIN Fees f ON s.student_id = f.student_id
WHERE f.status = 'Pending';