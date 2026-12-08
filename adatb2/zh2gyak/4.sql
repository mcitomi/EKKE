CREATE OR REPLACE TRIGGER trg_jegytorles 
BEFORE DELETE 
ON jegyek 
FOR EACH ROW 
DECLARE 

BEGIN 
    IF :old.vasarlas_ideje < systimestamp - interval '14' day THEN 
        RAISE_APPLICATION_ERROR(-20003, 'A jegy már nem törölhető');
    END IF;
END;
/