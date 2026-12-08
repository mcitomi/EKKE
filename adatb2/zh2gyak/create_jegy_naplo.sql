create table jegy_naplo (
    id              number(10,0) generated always as identity primary key,
    jegy_id         number(10,0) not null,
    eloado          varchar2(100) not null,
    regi_darab      number(2,0),
    uj_darab        number(2,0),
    modositas_ideje timestamp default systimestamp not null
);
