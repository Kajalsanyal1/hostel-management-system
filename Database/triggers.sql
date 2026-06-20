USE HostelDB;

DELIMITER //
CREATE TRIGGER update_occupancy_after_insert
AFTER INSERT ON Allocation
FOR EACH ROW
BEGIN
    UPDATE Room
    SET occupied = IFNULL(occupied, 0) + 1
    WHERE room_id = NEW.room_id;
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER update_occupancy_after_delete
AFTER DELETE ON Allocation
FOR EACH ROW
BEGIN
    UPDATE Room
    SET occupied = IFNULL(occupied, 0) - 1
    WHERE room_id = OLD.room_id;
END //
DELIMITER ;