CREATE OR REPLACE TRIGGER trg_jegynaplo 
BEFORE UPDATE 
ON jegyek
FOR EACH ROW 
DECLARE 
    v_eloado koncertek.eloado%type;
    v_helyszin koncertek.helyszin%type;
BEGIN 
    SELECT eloado, helyszin INTO v_eloado, v_helyszin FROM koncertek WHERE id = :new.koncert_id;

    IF v_helyszin = 'klub' AND :new.darab > 4 THEN 
        RAISE_APPLICATION_ERROR(-20002, 'Klub koncertre max 4 jegy vehető');
    END IF;

    INSERT INTO jegy_naplo (jegy_id, eloado, regi_darab, uj_darab) VALUES (:new.id, v_eloado, :old.darab, :new.darab);

END;
/