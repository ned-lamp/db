-- Create table to store radius and area
CREATE TABLE areas (
    radius NUMBER,
    area NUMBER
);

-- PL/SQL block to insert values
DECLARE
    r NUMBER;       -- variable for radius
    a NUMBER;       -- variable for area
BEGIN
    FOR r IN 5..9 LOOP
        a := 3.14 * r * r;
        INSERT INTO areas VALUES (r, a);
    END LOOP;
    COMMIT;
END;
/



------------------------------------------------------

CREATE TABLE areas (
    radius INT,
    area DOUBLE
);

DELIMITER $$

CREATE PROCEDURE calc_area()
BEGIN
    DECLARE r INT DEFAULT 5;
    DECLARE a DOUBLE;
    WHILE r <= 9 DO
        SET a = 3.14 * r * r;
        INSERT INTO areas VALUES (r, a);
        SET r = r + 1;
    END WHILE;
END$$

DELIMITER ;

CALL calc_area();
