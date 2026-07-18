DELIMITER //
CREATE PROCEDURE insertUser(
    IN userType VARCHAR(50),
    IN email VARCHAR(50)
)
BEGIN
    -- Write your code here
  INSERT INTO users(email, userTypeId) VALUES (email, (SELECT id FROM userTypes WHERE userTypes.userType = userType));
END//
DELIMITER ;
