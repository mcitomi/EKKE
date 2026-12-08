create table koncertek (
    id           number(4,0) not null primary key,
    eloado       varchar2(100) not null,
    helyszin     varchar2(100) not null check ( helyszin in ( 'klub',
                                                           'arena',
                                                           'stadion' ) ),
    elozenekarok number(1,0) not null
);

INSERT INTO koncertek (id, eloado, helyszin, elozenekarok)
VALUES (4001, 'Kék Fény', 'klub', 0);

INSERT INTO koncertek (id, eloado, helyszin, elozenekarok)
VALUES (4002, 'Hajnali Vonat', 'arena', 2);

INSERT INTO koncertek (id, eloado, helyszin, elozenekarok)
VALUES (4003, 'Északi Szél', 'stadion', 3);

INSERT INTO koncertek (id, eloado, helyszin, elozenekarok)
VALUES (4004, 'Rozsdás Gitár', 'klub', 1);

INSERT INTO koncertek (id, eloado, helyszin, elozenekarok)
VALUES (4005, 'Csendes Vihar', 'arena', 1);

commit;
