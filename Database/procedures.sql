USE HostelDB;

DELIMITER //
CREATE PROCEDURE AddStudent(
    IN sid INT,
    IN sname VARCHAR(50),
    IN sgender VARCHAR(10),
    IN sphone VARCHAR(15),
    IN scourse VARCHAR(50)
)
BEGIN
    INSERT INTO Student VALUES(sid, sname, sgender, sphone, scourse);
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE AvailableRooms()
BEGIN
    SELECT * FROM Room
    WHERE occupied < capacity;
END //
DELIMITER ;