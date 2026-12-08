-- Előfeltétel: create_vasarlok.sql, create_koncertek.sql, valamint az 1. feladat jegyek táblája.
-- A 4-es vásárlónak szándékosan nincs jegye; csak a legfeljebb 14 napja vásárolt jegyek válthatók vissza.

INSERT INTO jegyek (id, vasarlo_id, koncert_id, kategoria, vasarlas_ideje, darab)
VALUES (1, 1, 4001, 'A', systimestamp - interval '3' day, 4);

INSERT INTO jegyek (id, vasarlo_id, koncert_id, kategoria, vasarlas_ideje, darab)
VALUES (2, 1, 4003, 'V', systimestamp - interval '20' day, 2);

INSERT INTO jegyek (id, vasarlo_id, koncert_id, kategoria, vasarlas_ideje, darab)
VALUES (3, 1, 4002, 'U', systimestamp - interval '1' day, 3);

INSERT INTO jegyek (id, vasarlo_id, koncert_id, kategoria, vasarlas_ideje, darab)
VALUES (4, 2, 4005, 'A', systimestamp - interval '10' day, 6);

INSERT INTO jegyek (id, vasarlo_id, koncert_id, kategoria, vasarlas_ideje, darab)
VALUES (5, 3, 4004, 'U', systimestamp - interval '40' day, 2);

INSERT INTO jegyek (id, vasarlo_id, koncert_id, kategoria, vasarlas_ideje, darab)
VALUES (6, 3, 4003, 'A', systimestamp, 8);

INSERT INTO jegyek (id, vasarlo_id, koncert_id, kategoria, vasarlas_ideje, darab)
VALUES (7, 5, 4001, 'V', systimestamp - interval '15' day, 1);

COMMIT;
