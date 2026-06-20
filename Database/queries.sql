USE HostelDB;

-- 1. Display all students
SELECT * FROM Student;

-- 2. Display all rooms
SELECT * FROM Room;

-- 3. Students from a specific course
SELECT name FROM Student WHERE course = 'BCA';

-- 4. Pending fee students
SELECT * FROM Fees WHERE status = 'Pending';

-- 5. Fully occupied rooms
SELECT room_id FROM Room WHERE capacity = occupied;

-- 6. Count students per room
SELECT room_id, COUNT(student_id)
FROM Allocation
GROUP BY room_id;

-- 7. Total fees collected
SELECT SUM(amount) FROM Fees WHERE status = 'Paid';

-- 8. Average fee amount
SELECT AVG(amount) FROM Fees;

-- 9. Students paying high fees
SELECT * FROM Student
WHERE student_id IN
(SELECT student_id FROM Fees WHERE amount > 5000);

-- 10. Student with room details (JOIN)
SELECT s.name, r.room_id
FROM Student s
JOIN Allocation a ON s.student_id = a.student_id
JOIN Room r ON a.room_id = r.room_id;

-- 11. Student fee status
SELECT s.name, f.status
FROM Student s
JOIN Fees f ON s.student_id = f.student_id;

-- 12. Complaint details
SELECT s.name, c.description
FROM Student s
JOIN Complaint c ON s.student_id = c.student_id;

-- 13. Visitor records
SELECT s.name, v.visitor_name
FROM Student s
JOIN Visitor v ON s.student_id = v.student_id;

-- 14. Students without complaints
SELECT name FROM Student
WHERE student_id NOT IN
(SELECT student_id FROM Complaint);

-- 15. Students without visitors
SELECT name FROM Student
WHERE student_id NOT IN
(SELECT student_id FROM Visitor);

-- 16. Late entries
SELECT * FROM Visitor
WHERE TIME(entry_time) > '22:00:00';

-- 17. Students with multiple complaints
SELECT student_id, COUNT(*)
FROM Complaint
GROUP BY student_id
HAVING COUNT(*) > 1;

-- 18. Room with maximum students
SELECT room_id
FROM Allocation
GROUP BY room_id
ORDER BY COUNT(*) DESC
LIMIT 1;

-- 19. Student who paid highest fee
SELECT * FROM Student
WHERE student_id = (
    SELECT student_id
    FROM Fees
    ORDER BY amount DESC
    LIMIT 1
);

-- 20. Complaint count by type
SELECT description, COUNT(*)
FROM Complaint
GROUP BY description;