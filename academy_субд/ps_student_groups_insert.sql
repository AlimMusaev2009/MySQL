DELIMITER //

CREATE FUNCTION get_group_name(id_num INT) 
RETURNS VARCHAR(100)
DETERMINISTIC
BEGIN
    RETURN CONCAT('Group-', id_num);
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE ps_student_groups_insert(IN count_groups INT)
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE random_course_id INT;

    WHILE i <= count_groups DO
        SET random_course_id = FLOOR(1 + RAND() * 5);
        
        INSERT INTO student_groups (group_name, course_id, student_count, created_at)
        VALUES (
            get_group_name(i),
            random_course_id, 
            FLOOR(10 + RAND() * 20), 
            CURDATE()
        );

        SET i = i + 1;
    END WHILE;
END //

DELIMITER ;

CALL ps_student_groups_insert(10);
