DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
-- Lối logic: Dùng NEW thay vị OLD khiên toàn bộ hệ thông bị "tê liệt"
IF OLD.status = 'Completed' THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lôi: Không được phép thao tắc trên lịch khắn
này!'EŅD IF;
END //

DELIMITER ;