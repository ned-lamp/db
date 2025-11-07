-- Create required tables
CREATE TABLE stud_marks (
    roll NUMBER PRIMARY KEY,
    name VARCHAR2(50),
    total_marks NUMBER
);

CREATE TABLE result (
    roll NUMBER,
    name VARCHAR2(50),
    class VARCHAR2(30)
);

-- Insert some sample data
INSERT INTO stud_marks VALUES (1, 'Ayush', 1200);
INSERT INTO stud_marks VALUES (2, 'Nikhil', 950);
INSERT INTO stud_marks VALUES (3, 'Nilesh', 860);
INSERT INTO stud_marks VALUES (4, 'Raj', 700);
COMMIT;

-- Create stored procedure
CREATE OR REPLACE PROCEDURE proc_grade IS
    v_roll stud_marks.roll%TYPE;
    v_name stud_marks.name%TYPE;
    v_total stud_marks.total_marks%TYPE;
    v_class VARCHAR2(30);
    
    CURSOR c1 IS SELECT roll, name, total_marks FROM stud_marks;
BEGIN
    FOR rec IN c1 LOOP
        v_roll := rec.roll;
        v_name := rec.name;
        v_total := rec.total_marks;
        
        IF v_total >= 990 AND v_total <= 1500 THEN
            v_class := 'Distinction';
        ELSIF v_total BETWEEN 900 AND 989 THEN
            v_class := 'First Class';
        ELSIF v_total BETWEEN 825 AND 899 THEN
            v_class := 'Higher Second Class';
        ELSE
            v_class := 'Fail';
        END IF;
        
        INSERT INTO result VALUES (v_roll, v_name, v_class);
    END LOOP;
    COMMIT;
END;
/

-- PL/SQL block to execute the procedure
BEGIN
    proc_grade;
END;
/

-- Check the results
SELECT * FROM result;


------------------------------------------------------------------
CREATE TABLE stud_marks (
    roll INT PRIMARY KEY,
    name VARCHAR(50),
    total_marks INT
);

CREATE TABLE result (
    roll INT,
    name VARCHAR(50),
    class VARCHAR(30)
);

INSERT INTO stud_marks VALUES 
(1, 'Ayush', 1200),
(2, 'Nikhil', 950),
(3, 'Nilesh', 860),
(4, 'Raj', 700);

DELIMITER $$

CREATE PROCEDURE proc_grade()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_roll INT;
    DECLARE v_name VARCHAR(50);
    DECLARE v_total INT;
    DECLARE v_class VARCHAR(30);
    
    DECLARE cur CURSOR FOR SELECT roll, name, total_marks FROM stud_marks;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO v_roll, v_name, v_total;
        IF done THEN
            LEAVE read_loop;
        END IF;

        IF v_total >= 990 AND v_total <= 1500 THEN
            SET v_class = 'Distinction';
        ELSEIF v_total BETWEEN 900 AND 989 THEN
            SET v_class = 'First Class';
        ELSEIF v_total BETWEEN 825 AND 899 THEN
            SET v_class = 'Higher Second Class';
        ELSE
            SET v_class = 'Fail';
        END IF;

        INSERT INTO result VALUES (v_roll, v_name, v_class);
    END LOOP;

    CLOSE cur;
END$$

DELIMITER ;

-- Execute the procedure
CALL proc_grade();

-- Check results
SELECT * FROM result;

