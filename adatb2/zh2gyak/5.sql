CREATE OR REPLACE PROCEDURE vasarloJegyei (
    p_vasarlo_id IN vasarlok.id%type
) AS
    CURSOR c_jegyek IS SELECT eloado, helyszin, darab, kategoria, koncertek.id FROM jegyek INNER JOIN koncertek ON koncertek.id = jegyek.koncert_id WHERE vasarlo_id = p_vasarlo_id;

    v_eloado koncertek.eloado%type;
    v_helyszin koncertek.helyszin%type;
    v_darab jegyek.darab%type;
    v_kategoria jegyek.kategoria%type;
    v_koncert_id koncertek.id%type;

    v_eladott_jegyek integer;
    v_vegosszeg integer;

    v_osszeg integer;
BEGIN 
    v_eladott_jegyek := 0;
    v_vegosszeg := 0;
    
    OPEN c_jegyek;
    LOOP 
        FETCH c_jegyek INTO v_eloado, v_helyszin, v_darab, v_kategoria, v_koncert_id;

        EXIT WHEN c_jegyek%notfound;

        v_osszeg := getJegyAr(v_koncert_id, v_kategoria);

        DBMS_OUTPUT.PUT_LINE(v_eloado || ' (' || v_helyszin || '): ' || v_darab || ' db jegy, fizetendő: ' || v_osszeg);

        v_vegosszeg := v_vegosszeg + v_osszeg;

        v_eladott_jegyek := v_eladott_jegyek + 1;
    END LOOP;

    CLOSE c_jegyek;

    if v_eladott_jegyek = 0 then
        dbms_output.put_line('A vásárlónak nincs jegye');
    else
        dbms_output.put_line('Összesen: ' || v_eladott_jegyek || ' db vásárlás, ' || v_vegosszeg || ' Ft');
    end if;

EXCEPTION
    when others then
        if c_jegyek%isopen then
            close c_jegyek;
        end if;
        dbms_output.put_line('Hiba a jegyvásárlások feldolgozása során');
END;
/

declare

begin
    VASARLOJEGYEI(2);
end;
/