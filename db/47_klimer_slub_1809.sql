-- Porcja 47 (30.12.2026): ślub Karola Klimera i Elżbiety Lakierowiczówny, Borów (par. Odechów) 25.01.1809 – skan FamilySearch.
insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:odechow-borow:1809:M:1', 'akt ślubu', 'Wpis ślubu Karola Klimera i Elżbiety Lakierowiczówny, Borów (par. Odechów) 1809', 1809, null, 'Odechów rzymskokatolicka', 'Borów', 'łaciński',
   '{"data":"1809-01-25","pan_mlody":"Carolus Klimer, honestus, 22 l., kawaler","panna_mloda":"Elisabeth Lakierowiczówna, 25 l., panna","swiadkowie":["Kazimierz … (?)","Michael Lipski"],"udzielil":"ks. Andrzej Wróblewski, wikariusz","rodzice":"księga nie podaje","skan":"FamilySearch, Kielce › Borów › Marriages 1798–1830, obraz 2 z 6 (s. 102)"}',
   'https://www.familysearch.org/ark:/61903/3:1:S3HT-DW56-S', '2026-12-30 09:35+01', 'browser',
   'Odczytane ze skanu (badania/skany/1809-odechow-borow-M-klimer-lakierowicz.md). Księga tabelaryczna wsi Borów; na s. 102–103 (1809–1824) drugiego ślubu Karola brak.');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('elzbieta-lakierowicz', 'Elżbieta', 'Klimer', 'Lakierowicz', 'K', false, '{szlezyngier}', 'niepewne', null, 1784, true, null, false, null, null, null,
   'Prawdopodobnie pierwsza żona Karola Klimera: ślub 25.01.1809 Borów (par. Odechów), 25 l. (skan). Córka Rozalia ur. i zm. X 1809 (indeks: zm. 28.10.1809 Borów, 2 dni, ojciec Karol). Zmarła zapewne przed ok. 1818 – zgonu nie szukano.');

insert into malzenstwo (a, b, data, rok, miejsce, pewnosc, uwagi) values
  ('karol-klimer', 'elzbieta-lakierowicz', '1809-01-25', 1809, null, 'prawdopodobne',
   'Borów, par. Odechów (skan, obraz 2 z 6). Że to ten sam Karol co ojciec Romualda: ta sama wieś (Karolina ur. 1819 Borów), wiek zgodny. Pierwsze małżeństwo Karola.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:odechow-borow:1809:M:1', 'karol-klimer', 'pan młody', 'prawdopodobne', 'Carolus Klimer, 22 l., kawaler, Borów – ta sama wieś co urodzenie córki Karoliny 1819.'),
  ('skan:odechow-borow:1809:M:1', 'elzbieta-lakierowicz', 'panna młoda', 'pewne', 'Elisabeth Lakierowiczówna, 25 l.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update osoba set ur_rok = 1787, ur_okolo = true,
  uwagi = uwagi || ' Porcja 47 (skan): ślub 25.01.1809 Borów z Elżbietą Lakierowiczówną – Karol 22 l., kawaler (ur. ok. 1787). W Borowie 1809–1824 drugiego ślubu brak – ślub z Maryanną zapewne w jej parafii. W 1815 w Borowie Marianna z Klimerów 1° v. Gąsiorowska (31 l.) wyszła za Józefa Wietrzyńskiego – zapewne krewna Karola; świadek 1816 Walenty Klimer.'
where id = 'karol-klimer';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' 30.12.2026 (porcja 47): ślub 1809 Borów (skan) – Karol 22 l., pierwsza żona Elżbieta Lakierowiczówna; w Borowie do 1824 drugiego ślubu brak. Szukać: zgon Elżbiety Klimer 1809–1818 (Odechów), ślub Karola z Maryanną ok. 1810–1818 w Ciepielowie/Chotczy (skany, nie indeks).'
where osoba = 'karol-klimer' and status = 'otwarte';
