create table jegyek (
    id number(10,0) not null primary key,
    vasarlo_id number(4,0) not null references vasarlok(id),
    koncert_id number(4,0) not null references koncertek(id),
    kategoria char(1) not null check (kategoria in ('A', 'U', 'V')),
    vasarlas_ideje timestamp default systimestamp,
    darab number(2,0) not null check (darab >= 1)
)