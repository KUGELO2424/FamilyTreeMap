-- Porcja 19: Słownik geograficzny Królestwa Polskiego na Polonie (29.12.2026 17:07–17:16), wyszukiwanie w OCR.
-- dir.icm.edu.pl pokazał kontrolę antybotową (403), więc ten serwis pominięty; te same tomy są w domenie publicznej na Polonie.

update miejsce set uwagi = uwagi
  || ' Słownik geograficzny t. VI (1885), s. 820: „Mutwica, wś i dobra, pow. piński, w 3 okr. pol. płotnickim, gm. Moroczna, '
  || 'nad kotliną odnogi Prypeci, przy dr. z Moroczna do Niańkowicz; wś ma 13 osad, 65 mk. Dobra, dziedzictwo dawne Nielubowiczów, '
  || 'mają przeszło 58 włók; miejscowość odludna, poleska, bogata w łąki i ryby.” Moroczna (s. 681–682): wieś o 50 wiorst od Pińska, '
  || 'cerkiew parafialna (prawosławna). Parafii katolickiej Słownik nie podaje.'
where id = 'mutwica';

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('polona:84d2b646-1e9c-44d0-9f9b-c2f90c47d68f:s820', 'słownik geograficzny',
   'Słownik geograficzny Królestwa Polskiego, t. VI (1885), s. 820: Mutwica', 1885, null, null, 'Mutwica', 'polski',
   '{"haslo":"Mutwica, wś i dobra, pow. piński","gmina":"Moroczna","okreg_policyjny":"3, płotnicki","osady":13,"mieszkancy":65,"dobra":"dziedzictwo dawne Nielubowiczów, przeszło 58 włók","sasiedztwo":"przy drodze z Moroczna do Niańkowicz","moroczna_s681":"wieś, pow. piński, 50 wiorst od Pińska, cerkiew parafialna"}',
   'https://polona.pl/item-view/84d2b646-1e9c-44d0-9f9b-c2f90c47d68f?page=823', '2026-12-29 17:09+01', 'browser',
   'Odczyt z warstwy OCR Polony (egzemplarz BN). Autor hasła: A. Jel. (Aleksander Jelski).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('polona:84d2b646-1e9c-44d0-9f9b-c2f90c47d68f:s820', 'hieronim-tukalski-nielubowicz', 'miejsce urodzenia', 'prawdopodobne',
   'Mutwica w pow. pińskim to „dziedzictwo dawne Nielubowiczów” – potwierdza, że chodzi o tę Mutwicę (a nie chutor w gm. Ołtusz), i wiąże ją z rodem.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (Polona, Słownik geograficzny t. VI s. 820): Mutwica to wieś i dobra w pow. pińskim, gm. Moroczna, „dziedzictwo dawne Nielubowiczów”, '
  || 'więc chodzi o Mutwicę z bazy. Cerkiew parafialna w Morocznej (prawosławna). Parafia rzymskokatolicka nieznana – szukać w spisach '
  || 'parafii diecezji mińskiej/pińskiej (np. Pińsk, Pohost Zahorodzki, Lubieszów) albo w aktach Morocznej, jeśli rodzina była prawosławna.'
where osoba = 'hieronim-tukalski-nielubowicz' and tresc like 'Akt urodzenia (chrztu) Hieronima%';

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (Polona, OCR): Słownik geograficzny t. III nie ma „Jenkowicze” ani „Jeńkowicze”; t. VII nie znajduje „Niańkowicze/Niankowicze” '
  || '(może błąd OCR). Hipoteza do sprawdzenia: Niańkowicze, wieś przy drodze z Morocznej obok Mutwicy (Słownik t. VI s. 820) – brzmi podobnie do „Jenkowicze”.'
where osoba = 'wladyslaw-tukalski-nielubowicz';
