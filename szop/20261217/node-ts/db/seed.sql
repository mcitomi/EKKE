-- Műfajok
INSERT INTO genres (id, name) VALUES 
(1, 'Thriller'), 
(2, 'Dráma'), 
(3, 'Horror'), 
(4, 'Sci-Fi'), 
(5, 'Fantasy'), 
(6, 'Krimi'), 
(7, 'Vígjáték');

-- film és sorozat adatai
INSERT INTO films (id, title, genre_id, type, duration_minutes, release_year, streaming_release_date, thumbnail_url) VALUES
(1, 'Kontroll', 1, 'film', 105, 2003, '2021-04-01', 'https://www.themoviedb.org/t/p/w600_and_h900_face/wtK8xY4gxSw9Sm85sNjinknQjRq.jpg'),
(2, 'A besúgó', 2, 'sorozat', 45, 2022, '2022-04-01', 'https://www.themoviedb.org/t/p/w600_and_h900_face/wZOCbdFu3PXciS0645Btp9a6dlX.jpg'),
(3, 'Az örökség', 3, 'film', 127, 2018, '2020-06-15', 'https://www.themoviedb.org/t/p/w600_and_h900_face/f2I47a3z18p95nIdzirDUwdCmSd.jpg'),
(4, 'Testről és lélekről', 2, 'film', 116, 2017, '2018-02-02', 'https://www.themoviedb.org/t/p/w600_and_h900_face/lQzXyB1kQBb5uYYDPSge8U68SaN.jpg'),
(5, 'Saul fia', 2, 'film', 107, 2015, '2019-11-10', 'https://www.themoviedb.org/t/p/w600_and_h900_face/2Wwry3NpctToC0qzMyTOqFxZVdZ.jpg'),
(6, 'Aranyélet', 6, 'sorozat', 55, 2015, '2015-11-08', 'https://www.themoviedb.org/t/p/w600_and_h900_face/flEeYhreChxcQcbBrcGB3JrhPRQ.jpg'),
(7, 'Csernobil', 2, 'sorozat', 65, 2019, '2019-05-07', 'https://www.themoviedb.org/t/p/w600_and_h900_face/bpTdFziBQAx1g9hhhZeLRubRVK0.jpg'),
(8, 'Sötétség (Dark)', 4, 'sorozat', 53, 2017, '2017-12-01', 'https://www.themoviedb.org/t/p/w600_and_h900_face/pIlwYFoSOzqTJjMoLpgxBeiN2Pl.jpg'),
(9, 'Élősködők', 1, 'film', 132, 2019, '2020-04-08', 'https://www.themoviedb.org/t/p/w600_and_h900_face/kIvu99VgwSikNBVzcfGTF837rHc.jpg'),
(10, 'Eredet', 4, 'film', 148, 2010, '2021-01-01', 'https://www.themoviedb.org/t/p/w600_and_h900_face/4Kc9ij5DeAwexVwVoT0fGHWK5WM.jpg'),
(11, 'Dűne', 4, 'film', 155, 2021, '2022-03-08', 'https://www.themoviedb.org/t/p/w600_and_h900_face/pjK23LsatDQwDDveNmNqWbArX5T.jpg'),
(12, 'A vezércsel', 2, 'sorozat', 60, 2020, '2020-10-23', 'https://www.themoviedb.org/t/p/w600_and_h900_face/3i5RIcyeDioW7WFN9fihyuWwOzT.jpg'),
(13, 'Totál szívás (Breaking Bad)', 6, 'sorozat', 47, 2008, '2014-02-10', 'https://www.themoviedb.org/t/p/w600_and_h900_face/rB2zuh010Qh7LS1qgqG319kTx0H.jpg'),
(14, 'Liza, a rókatündér', 7, 'film', 98, 2015, '2020-05-12', 'https://www.themoviedb.org/t/p/w600_and_h900_face/fJaE1v3c8uFbkRl46VyVS2sgP9L.jpg'),
(15, 'Fehér éjszakák', 3, 'film', 148, 2019, '2021-07-03', 'https://www.themoviedb.org/t/p/w600_and_h900_face/xWI89ILpXDjhed31EL5NIxfyhyV.jpg'),
(16, 'Vaják', 5, 'sorozat', 60, 2019, '2019-12-20', 'https://www.themoviedb.org/t/p/w600_and_h900_face/qJU4px38JAEF4iN5sh41EkO2n7x.jpg');

-- Minta megtekintések a rangsorhoz
INSERT INTO views (film_id, user_identifier) VALUES
-- 1. hely: A besúgó (8 megtekintés)
(2, 'user_01'), (2, 'user_02'), (2, 'user_03'), (2, 'user_04'), (2, 'user_05'), (2, 'user_06'), (2, 'user_07'), (2, 'user_08'),
-- 2. hely: Kontroll (7 megtekintés)
(1, 'user_01'), (1, 'user_02'), (1, 'user_03'), (1, 'user_05'), (1, 'user_09'), (1, 'user_10'), (1, 'user_11'),
-- 3. hely: Aranyélet (6 megtekintés)
(6, 'user_01'), (6, 'user_04'), (6, 'user_06'), (6, 'user_08'), (6, 'user_12'), (6, 'user_13'),
-- 4. hely: Az örökség (5 megtekintés)
(3, 'user_02'), (3, 'user_03'), (3, 'user_07'), (3, 'user_14'), (3, 'user_15'),
-- 5. hely: Csernobil (5 megtekintés)
(7, 'user_01'), (7, 'user_05'), (7, 'user_09'), (7, 'user_10'), (7, 'user_16'),
-- 6. hely: Élősködők (4 megtekintés)
(9, 'user_02'), (9, 'user_06'), (9, 'user_11'), (9, 'user_14'),
-- 7. hely: Dűne (4 megtekintés)
(11, 'user_03'), (11, 'user_08'), (11, 'user_12'), (11, 'user_15'),
-- 8. hely: Sötétség (Dark) (3 megtekintés)
(8, 'user_04'), (8, 'user_07'), (8, 'user_13'),
-- 9. hely: Saul fia (3 megtekintés)
(5, 'user_01'), (5, 'user_10'), (5, 'user_16'),
-- 10. hely: Totál szívás (2 megtekintés)
(13, 'user_05'), (13, 'user_09'),
-- Top 10-en kívüli további megtekintések (1-1 megtekintés)
(4, 'user_02'),
(10, 'user_06'),
(12, 'user_11'),
(14, 'user_14');