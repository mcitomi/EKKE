CREATE OR REPLACE FUNCTION getJegyAr (
    koncert_id IN koncertek.id%type,
    kategoria IN jegyek.kategoria%type

) RETURN integer AS
    v_helyszin koncertek.helyszin%type;
    v_ar integer;
    v_elozenekarok koncertek.elozenekarok%type;

BEGIN
    v_ar := 0;
    v_elozenekarok := 0;

    SELECT helyszin, elozenekarok INTO v_helyszin, v_elozenekarok FROM koncertek WHERE id = koncert_id;

    IF v_helyszin = 'klub' THEN
        v_ar := 6000;
    ELSIF v_helyszin = 'arena' THEN
        v_ar := 12000;
    ELSIF v_helyszin = 'stadion' THEN
        v_ar := 18000;
    END IF;

    IF kategoria = 'A' THEN
        v_ar := v_ar + (v_ar * 0.05);
    ELSIF kategoria = 'U' THEN
        v_ar := v_ar + (v_ar * 0.15);
    ELSIF kategoria = 'V' THEN
        v_ar := v_ar * 1.5;
    END IF;

    v_ar := v_ar + (v_elozenekarok * 1500);

    IF v_ar > 50000 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Túl drága a jegy');
    END IF;

    return v_ar;

END;
/