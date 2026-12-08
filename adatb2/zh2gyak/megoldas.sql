-- 1. feladat

create table jegyek (
    id             number(10,0) not null primary key,
    vasarlo_id     number(4,0) not null,
    koncert_id     number(4,0) not null,
    kategoria      char(1) not null check (kategoria in ('A', 'U', 'V')),
    vasarlas_ideje timestamp default systimestamp,
    darab          number(2,0) not null check (darab >= 1),
    constraint fk_vasarlok foreign key (vasarlo_id) references vasarlok (id),
    constraint fk_koncertek foreign key (koncert_id) references koncertek (id)
);

-- 2. feladat

create or replace function getJegyAr (
    p_koncert_id in koncertek.id%type,
    p_kategoria  in char
) return integer as
    v_helyszin     koncertek.helyszin%type;
    v_elozenekarok koncertek.elozenekarok%type;
    v_alapar       integer;
    v_ar           integer;
begin
    select helyszin, elozenekarok
      into v_helyszin, v_elozenekarok
      from koncertek
     where id = p_koncert_id;

    case v_helyszin
        when 'klub' then v_alapar := 6000;
        when 'arena' then v_alapar := 12000;
        when 'stadion' then v_alapar := 18000;
    end case;

    case p_kategoria
        when 'A' then v_ar := v_alapar * 1.05;
        when 'U' then v_ar := v_alapar * 1.15;
        when 'V' then v_ar := v_alapar * 1.50;
    end case;

    v_ar := v_ar + v_elozenekarok * 1500;

    if v_ar > 50000 then
        raise_application_error(-20001, 'A jegyár nem lehet több mint 50.000 Ft!');
    end if;

    return v_ar;
end;
/

-- 3. feladat

create or replace trigger jegyek_naplo_trg
before update 
on jegyek
for each row
declare
    v_eloado   koncertek.eloado%type;
    v_helyszin koncertek.helyszin%type;
begin
    select eloado, helyszin
      into v_eloado, v_helyszin
      from koncertek
     where id = :new.koncert_id;

    if v_helyszin = 'klub' and :new.darab > 4 then
        raise_application_error(-20002, 'Klubkoncertre egy vásárlásban legfeljebb 4 jegy vehető!');
    end if;

    insert into jegy_naplo (jegy_id, eloado, regi_darab, uj_darab)
    values (:new.id, v_eloado, :old.darab, :new.darab);
end;
/

-- 4. feladat (extra)

create or replace trigger jegyek_visszavaltas_trg
    before delete on jegyek
    for each row
begin
    if :old.vasarlas_ideje < systimestamp - interval '14' day then
        raise_application_error(-20003, 'A jegy a vásárlástól számított 14 nap után nem váltható vissza!');
    end if;
end;
/

-- 5. feladat

create or replace procedure vasarloJegyei (
    p_vasarlo_id in vasarlok.id%type
) is
    cursor c_jegyek is
        select k.id, k.eloado, k.helyszin, j.kategoria, j.darab
		from jegyek j
		inner join koncertek k on k.id = j.koncert_id
		where j.vasarlo_id = p_vasarlo_id;

    v_koncert_id koncertek.id%type;
    v_eloado     koncertek.eloado%type;
    v_helyszin   koncertek.helyszin%type;
    v_kategoria  jegyek.kategoria%type;
    v_darab      jegyek.darab%type;

    v_osszeg     integer;
    v_vegosszeg  integer := 0;
    v_db         integer;
begin
    open c_jegyek;
    loop
        fetch c_jegyek into v_koncert_id, v_eloado, v_helyszin, v_kategoria, v_darab;
        exit when c_jegyek%notfound;

        v_osszeg := getJegyAr(v_koncert_id, v_kategoria) * v_darab;
        v_vegosszeg := v_vegosszeg + v_osszeg;

        dbms_output.put_line(v_eloado || ' (' || v_helyszin || '): ' || v_darab
                             || ' db jegy, fizetendő: ' || v_osszeg || ' Ft');
    end loop;
    v_db := c_jegyek%rowcount;
    close c_jegyek;

    if v_db = 0 then
        dbms_output.put_line('A vásárlónak nincs jegye');
    else
        dbms_output.put_line('Összesen: ' || v_db || ' db vásárlás, ' || v_vegosszeg || ' Ft');
    end if;
exception
    when others then
        if c_jegyek%isopen then
            close c_jegyek;
        end if;
        dbms_output.put_line('Hiba a jegyvásárlások feldolgozása során');
end;
/
