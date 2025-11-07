-- Create sample tables
CREATE TABLE O_RollCall (
    roll_no NUMBER PRIMARY KEY,
    name VARCHAR2(50)
);

CREATE TABLE N_RollCall (
    roll_no NUMBER,
    name VARCHAR2(50)
);

-- Insert some sample data
INSERT INTO O_RollCall VALUES (1, 'Ayush');
INSERT INTO O_RollCall VALUES (2, 'Nikhil');

INSERT INTO N_RollCall VALUES (2, 'Nikhil');  -- already exists
INSERT INTO N_RollCall VALUES (3, 'Nilesh');  -- new record
INSERT INTO N_RollCall VALUES (4, 'Raj');     -- new record
COMMIT;

-- PL/SQL block using parameterized cursor
DECLARE
    CURSOR cur_new(p_roll NUMBER) IS
        SELECT roll_no, name FROM N_RollCall WHERE roll_no = p_roll;

    v_roll N_RollCall.roll_no%TYPE;
    v_name N_RollCall.name%TYPE;
    v_exists NUMBER;
BEGIN
    -- Loop through each record in new table
    FOR rec IN (SELECT roll_no FROM N_RollCall) LOOP
        
        -- Open parameterized cursor for current roll number
        OPEN cur_new(rec.roll_no);
        FETCH cur_new INTO v_roll, v_name;
        CLOSE cur_new;

        -- Check if roll number already exists in old table
        SELECT COUNT(*) INTO v_exists FROM O_RollCall WHERE roll_no = v_roll;

        IF v_exists = 0 THEN
            INSERT INTO O_RollCall VALUES (v_roll, v_name);
        END IF;

    END LOOP;
    COMMIT;
END;
/

-- Check merged data
SELECT * FROM O_RollCall;

---------------------------------------------------------
CREATE TABLE O_RollCall (
    roll_no INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE N_RollCall (
    roll_no INT,
    name VARCHAR(50)
);

INSERT INTO O_RollCall VALUES (1, 'Ayush'), (2, 'Nikhil');
INSERT INTO N_RollCall VALUES (2, 'Nikhil'), (3, 'Nilesh'), (4, 'Raj');

DELIMITER $$

CREATE PROCEDURE merge_rollcall()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_roll INT;
    DECLARE v_name VARCHAR(50);
    DECLARE v_exists INT;

    DECLARE cur CURSOR FOR SELECT roll_no, name FROM N_RollCall;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO v_roll, v_name;
        IF done THEN
            LEAVE read_loop;
        END IF;

        SELECT COUNT(*) INTO v_exists FROM O_RollCall WHERE roll_no = v_roll;

        IF v_exists = 0 THEN
            INSERT INTO O_RollCall VALUES (v_roll, v_name);
        END IF;
    END LOOP;

    CLOSE cur;
END$$

DELIMITER ;

-- Run the procedure
CALL merge_rollcall();

-- Check results
SELECT * FROM O_RollCall;
