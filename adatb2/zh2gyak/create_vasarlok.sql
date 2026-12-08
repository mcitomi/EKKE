create table vasarlok (
    id      number(4,0) not null primary key,
    nev     varchar2(250) not null,
    statusz char(1) not null check ( statusz in ( 'A', 'T' ) )
);

INSERT INTO vasarlok (id, nev, statusz) VALUES (1, 'Mészáros Dániel', 'A');
INSERT INTO vasarlok (id, nev, statusz) VALUES (2, 'Oláh Krisztina', 'A');
INSERT INTO vasarlok (id, nev, statusz) VALUES (3, 'Németh Balázs', 'T');
INSERT INTO vasarlok (id, nev, statusz) VALUES (4, 'Takács Lilla', 'A');
INSERT INTO vasarlok (id, nev, statusz) VALUES (5, 'Kocsis Máté', 'T');
COMMIT;
