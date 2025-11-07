-- Required Tables
CREATE TABLE Borrower (
    Roll_no NUMBER PRIMARY KEY,
    Name VARCHAR2(50),
    Date_of_Issue DATE,
    Name_of_Book VARCHAR2(100),
    Status CHAR(1)   -- 'I' for Issued, 'R' for Returned
);

CREATE TABLE Fine (
    Roll_no NUMBER,
    Date_of_Return DATE,
    Amt NUMBER
);

-- Sample Data
INSERT INTO Borrower VALUES (1, 'Ayush', TO_DATE('2025-10-01', 'YYYY-MM-DD'), 'DBMS', 'I');
INSERT INTO Borrower VALUES (2, 'Nikhil', TO_DATE('2025-09-20', 'YYYY-MM-DD'), 'AI', 'I');

-- PL/SQL Anonymous Block
DECLARE
    v_roll Borrower.Roll_no%TYPE;
    v_book Borrower.Name_of_Book%TYPE;
    v_date_issue DATE;
    v_days NUMBER;
    v_fine NUMBER := 0;
    no_record EXCEPTION;
BEGIN
    -- Accept input (simulate with assignment)
    v_roll := &Roll_no;
    v_book := '&Book_Name';

    -- Fetch issue date
    SELECT Date_of_Issue INTO v_date_issue
    FROM Borrower
    WHERE Roll_no = v_roll AND Name_of_Book = v_book AND Status = 'I';

    -- Calculate number of days since issue
    v_days := TRUNC(SYSDATE - v_date_issue);

    -- Calculate fine using IF-ELSE
    IF v_days > 30 THEN
        v_fine := v_days * 50;
    ELSIF v_days >= 15 THEN
        v_fine := v_days * 5;
    ELSE
        v_fine := 0;
    END IF;

    -- Update status to Returned
    UPDATE Borrower
    SET Status = 'R'
    WHERE Roll_no = v_roll AND Name_of_Book = v_book;

    -- If fine > 0, insert record in Fine table
    IF v_fine > 0 THEN
        INSERT INTO Fine VALUES (v_roll, SYSDATE, v_fine);
    END IF;

    DBMS_OUTPUT.PUT_LINE('Book returned successfully.');
    DBMS_OUTPUT.PUT_LINE('Total Days: ' || v_days);
    DBMS_OUTPUT.PUT_LINE('Fine: Rs.' || v_fine);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Error: No such record found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Some unexpected error occurred.');
END;
/

--------------------------------------------------------------------------------------

-- Required Tables
CREATE TABLE Borrower (
    Roll_no INT PRIMARY KEY,
    Name VARCHAR(50),
    Date_of_Issue DATE,
    Name_of_Book VARCHAR(100),
    Status CHAR(1)
);

CREATE TABLE Fine (
    Roll_no INT,
    Date_of_Return DATE,
    Amt DECIMAL(10,2)
);

-- Sample Data
INSERT INTO Borrower VALUES (1, 'Ayush', '2025-10-01', 'DBMS', 'I');
INSERT INTO Borrower VALUES (2, 'Nikhil', '2025-09-20', 'AI', 'I');

-- Stored Procedure
DELIMITER $$

CREATE PROCEDURE ReturnBook(IN p_roll INT, IN p_book VARCHAR(100))
BEGIN
    DECLARE v_date_issue DATE;
    DECLARE v_days INT;
    DECLARE v_fine DECIMAL(10,2);
    DECLARE not_found CONDITION FOR SQLSTATE '02000';
    DECLARE CONTINUE HANDLER FOR not_found
        SELECT 'Error: No such record found.' AS message;

    -- Get issue date
    SELECT Date_of_Issue INTO v_date_issue
    FROM Borrower
    WHERE Roll_no = p_roll AND Name_of_Book = p_book AND Status = 'I';

    -- Calculate days difference
    SET v_days = DATEDIFF(CURDATE(), v_date_issue);

    -- Fine logic
    IF v_days > 30 THEN
        SET v_fine = v_days * 50;
    ELSEIF v_days >= 15 THEN
        SET v_fine = v_days * 5;
    ELSE
        SET v_fine = 0;
    END IF;

    -- Update status
    UPDATE Borrower
    SET Status = 'R'
    WHERE Roll_no = p_roll AND Name_of_Book = p_book;

    -- Insert fine if applicable
    IF v_fine > 0 THEN
        INSERT INTO Fine VALUES (p_roll, CURDATE(), v_fine);
    END IF;

    -- Display result
    SELECT CONCAT('Book returned. Days: ', v_days, ', Fine: Rs.', v_fine) AS Result;
END$$

DELIMITER ;

-- Execute Procedure
CALL ReturnBook(1, 'DBMS');
