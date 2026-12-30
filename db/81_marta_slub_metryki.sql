-- Porcja 81 (30.12.2026): wynik negatywny – aktu ślubu Rafała Chrzanowskiego z Martą Tukalską-Nielubowicz
-- NIE MA w księdze małżeństw parafii św. Andrzeja w Warszawie 1911 (AP Warszawa, zespół 0159d, UMZ-1911,
-- metryki.genealodzy.pl, skany przejrzane w przeglądarce, 30.12.2026 20:46–20:53).
--  * Skorowidz alfabetyczny (SkM-1, SkM-3, SkM-4; ok. 297 aktów): brak „Хржановский” (Х), brak też pod К i Ш.
--  * Akta wg dat: nr 240 = 6/19 X, nr 241 = 8/21 X (jedyny akt z soboty 21 X 1911 n. st. – Antoni-Piotr Szybalski),
--    nr 242–243 = 9/22 X. Pana młodego Chrzanowskiego wśród nich nie ma.
--  * Wniosek: kościół św. Andrzeja „pp. kanoniczek” (pl. Teatralny) był tylko miejscem obrzędu; akt sporządzono
--    zapewne w parafii zamieszkania panny młodej (Droblin, ziemia siedlecka) albo pana młodego (Skaszewo, pow. pułtuski)
--    – albo w innej parafii warszawskiej. Geneteka (S, mazowieckie i Warszawa, Chrzanowski Rafał 1905–1923) – 0.

update malzenstwo set uwagi = uwagi || ' Aktu NIE MA w księdze małżeństw par. św. Andrzeja w Warszawie 1911 (skorowidz i akta nr 240–243 z 19–22 X 1911 sprawdzone na skanach metryki.genealodzy.pl, 30.12.2026) – akt spisano zapewne w parafii zamieszkania jednego z nowożeńców.'
where a = 'rafal-chrzanowski' and b = 'marta-tukalska-nielubowicz';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' 30.12.2026 (porcja 81): księga małżeństw par. św. Andrzeja (Warszawa) 1911 sprawdzona na skanach – aktu nie ma (w sobotę 21 X 1911 tylko akt 241, innej pary). Szukać w parafii Droblina (ustalić, do której parafii należał) i w parafii Skaszewa (pow. pułtuski).'
where id = 69;
