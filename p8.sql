-- Create main table
CREATE TABLE library (
    book_id NUMBER PRIMARY KEY,
    title VARCHAR2(100),
    author VARCHAR2(50)
);

-- Create audit table to track changes
CREATE TABLE library_audit (
    book_id NUMBER,
    title VARCHAR2(100),
    author VARCHAR2(50),
    action_type VARCHAR2(10),
    action_date DATE
);

-- Insert some data
INSERT INTO library VALUES (1, 'Wings of Fire', 'A.P.J. Abdul Kalam');
INSERT INTO library VALUES (2, 'Ignited Minds', 'A.P.J. Abdul Kalam');
COMMIT;

-- Create trigger
CREATE OR REPLACE TRIGGER trg_library_audit
AFTER UPDATE OR DELETE ON library
FOR EACH ROW
BEGIN
    IF UPDATING THEN
        INSERT INTO library_audit 
        VALUES (:OLD.book_id, :OLD.title, :OLD.author, 'UPDATE', SYSDATE);
    ELSIF DELETING THEN
        INSERT INTO library_audit 
        VALUES (:OLD.book_id, :OLD.title, :OLD.author, 'DELETE', SYSDATE);
    END IF;
END;
/

-- Test the trigger
UPDATE library SET title = 'Wings of Fire (Revised)' WHERE book_id = 1;
DELETE FROM library WHERE book_id = 2;
COMMIT;

-- Check results
SELECT * FROM library_audit;

---------------------------------------------------------
CREATE TABLE library (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(50)
);

CREATE TABLE library_audit (
    book_id INT,
    title VARCHAR(100),
    author VARCHAR(50),
    action_type VARCHAR(10),
    action_date DATETIME
);

INSERT INTO library VALUES 
(1, 'Wings of Fire', 'A.P.J. Abdul Kalam'),
(2, 'Ignited Minds', 'A.P.J. Abdul Kalam');

-- Trigger for update
DELIMITER $$

CREATE TRIGGER trg_library_update
AFTER UPDATE ON library
FOR EACH ROW
BEGIN
    INSERT INTO library_audit 
    VALUES (OLD.book_id, OLD.title, OLD.author, 'UPDATE', NOW());
END$$

DELIMITER ;

-- Trigger for delete
DELIMITER $$

CREATE TRIGGER trg_library_delete
AFTER DELETE ON library
FOR EACH ROW
BEGIN
    INSERT INTO library_audit 
    VALUES (OLD.book_id, OLD.title, OLD.author, 'DELETE', NOW());
END$$

DELIMITER ;

-- Test the triggers
UPDATE library SET title = 'Wings of Fire (Revised)' WHERE book_id = 1;
DELETE FROM library WHERE book_id = 2;

SELECT * FROM library_audit;
