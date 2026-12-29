-- Porcja 39 (29.12.2026, 23:16–23:36, praca nocna): przodkowie Grzegorza Cielniaka.
-- Odczyt skanu: badania/skany/1939-wierzbica-Z-120-grzegorz-cielniak.md; zapytania w badania/geneteka/README.md.
-- Wynik:
--  * Akt zgonu 120/1939 Wierzbica (skan FamilySearch): Grzegorz, 66 l. (ur. ok. 1873), syn Urbana i Józefy z Drożdżów, wdowa Eleonora z Mierzwów.
--    Te same imiona rodziców co w ślubie 41/1898 Radom (Maryanna Wojtal) – Grzegorz ojciec Jana i mąż Eleonory to jedna osoba (Q15).
--  * Urban Cielniak ur. 11.05.1841 Bierwce (Goryń 22/1841), syn Błażeja i Franciszki Górki; ślub Goryń 1866 (akt 1) z Józefą Dróżdż,
--    córką Stanisława i Agnieszki Ciołek. Rodzeństwo Grzegorza: Walenty 1867, Apolonia †1877, Wojciech †1879 Radom, Wojciech 1881 †1881,
--    Józef 1882, Agnieszka 1886, Stanisław (∞ Lisów 1900 Barbara Jańczyk). Ok. 1893 Urban miał drugą żonę, Franciszkę Maj (dzieci 1894, 1895).
--  * Urodzenia Grzegorza w indeksach brak (Cielniak/Cielnik/Celniak 1855–1885 w mazowieckim).

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, uwagi) values
  ('bierwce', 'Bierwce', 'wieś', null, 'radomski', 'mazowieckie',
   'W 1841 r. w parafii Goryń, później w parafii Lisów. Tu urodził się Urban Cielniak (akt 22/1841 Goryń).');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:wierzbica:1939:Z:120', 'akt zgonu',
   'Akt zgonu Grzegorza Cielniaka, Wierzbica 1939', 1939, '120', 'wierzbica-rk', 'Wierzbica', 'polski',
   '{"data_zgonu":"1939-12-15","godzina":"9 rano","zmarly":"Grzegorz Cielniak, 66 l.","rodzice":"Urban i Józefa z Drożdżów","wdowa":"Eleonora z Mierzwów","zglaszajacy":"Józef Żurawski (?) i Kazimierz Kwiecień (?), pełnoletni z Wierzbicy","ksiadz":"ks. Piotr Dembowski, proboszcz","film":"Wierzbica, Deaths 1935–1944, zdjęcie 182 z 519"}',
   'https://www.familysearch.org/ark:/61903/3:1:939V-YJS7-LT', '2026-12-29 23:36+01', 'browser',
   'Odczytane ze skanu (badania/skany/1939-wierzbica-Z-120-grzegorz-cielniak.md). Wiek 66 l. → ur. ok. 1873.'),
  ('geneteka:goryn:1841:U:22', 'akt urodzenia',
   'Indeks aktu urodzenia Urbana Cielniaka, Goryń 1841 (Bierwce)', 1841, '22', 'Goryń rzymskokatolicka', 'Bierwce', 'polski',
   '{"data_urodzenia":"1841-05-11","dziecko":"Urban Cielniak","ojciec":"Błażej („Błażey”)","matka":"Franciszka Górka","uwagi_indeksu":"plik 7"}',
   'https://szukajwarchiwach.gov.pl/jednostka/-/jednostka/2926634', '2026-12-29 23:27+01', 'browser',
   'Tylko indeks Geneteki.'),
  ('geneteka:goryn:1866:M:1', 'akt ślubu',
   'Indeks aktu ślubu Urbana Cielniaka i Józefy Dróżdż, Goryń 1866', 1866, '1', 'Goryń rzymskokatolicka', 'Goryń', 'polski',
   '{"pan_mlody":"Urban Cielniak","rodzice_pana_mlodego":"Błażej, Franciszka","panna_mloda":"Józefa Dróźdź","rodzice_panny_mlodej":"Stanisław, Agnieszka Ciołek"}',
   'https://szukajwarchiwach.gov.pl/jednostka/-/jednostka/2926659', '2026-12-29 23:25+01', 'browser',
   'Tylko indeks Geneteki (bez daty). Skan w Szukajwarchiwach – nieprzeglądany.');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('blazej-cielniak', 'Błażej', 'Cielniak', null, 'M', false, '{szlezyngier}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Ojciec Urbana (indeksy: urodzenie 22/1841 i ślub 1/1866 Goryń).'),
  ('franciszka-gorka', 'Franciszka', 'Cielniak', 'Górka', 'K', false, '{szlezyngier}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Matka Urbana (indeks urodzenia 22/1841 Goryń: „Franciszka Górka”).'),
  ('stanislaw-drozdz', 'Stanisław', 'Dróżdż', null, 'M', false, '{szlezyngier}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Ojciec Józefy (indeks ślubu 1/1866 Goryń).'),
  ('agnieszka-ciolek', 'Agnieszka', 'Dróżdż', 'Ciołek', 'K', false, '{szlezyngier}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Matka Józefy (indeks ślubu 1/1866 Goryń).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('urban-cielniak', 'blazej-cielniak', 'prawdopodobne', 'Indeksy: urodzenie 22/1841 i ślub 1/1866 Goryń.'),
  ('urban-cielniak', 'franciszka-gorka', 'prawdopodobne', 'Indeks urodzenia 22/1841 Goryń; w ślubie 1866 „Franciszka”.'),
  ('jozefa-drozd', 'stanislaw-drozdz', 'prawdopodobne', 'Indeks ślubu 1/1866 Goryń.'),
  ('jozefa-drozd', 'agnieszka-ciolek', 'prawdopodobne', 'Indeks ślubu 1/1866 Goryń.');

insert into malzenstwo (a, b, data, rok, miejsce, pewnosc, uwagi) values
  ('blazej-cielniak', 'franciszka-gorka', null, null, null, 'prawdopodobne', 'Rodzice Urbana – indeksy 1841 i 1866.'),
  ('stanislaw-drozdz', 'agnieszka-ciolek', null, null, null, 'prawdopodobne', 'Rodzice Józefy – indeks 1866.');

update malzenstwo set rok = 1866, pewnosc = 'prawdopodobne',
  uwagi = 'Indeks aktu ślubu 1/1866 Goryń: Urban (Błażej, Franciszka) × Józefa Dróźdź (Stanisław, Agnieszka Ciołek). Pierwsze dziecko (Walenty) ur. 08.02.1867. Józefa zmarła zapewne między 1886 a ok. 1893 – potem Urban miał dzieci z Franciszką Maj.'
where a = 'urban-cielniak' and b = 'jozefa-drozd';

update osoba set ur_data = '1841-05-11', ur_rok = 1841, ur_okolo = false, ur_miejsce = 'bierwce', ur_miejsce_pewne = true,
  uwagi = uwagi || ' Ur. 11.05.1841 w Bierwcach, parafia Goryń (akt 22/1841, indeks), syn Błażeja i Franciszki Górki. Ślub 1866 Goryń (akt 1) z Józefą Dróżdż. '
       || 'Dzieci z Józefą (indeksy): Walenty 1867 Kruszyny, Grzegorz ok. 1873, Apolonia (zm. 1877), Wojciech (zm. 24.12.1879 Radom św. Jan), Wojciech 1881 (zm. 1881), '
       || 'Józef 1882 (Bierwce), Agnieszka 1886 (Godzisz), Stanisław (∞ Lisów 1900 Barbara Jańczyk). Z drugą żoną Franciszką Maj: Marianna 1894, Antonina 1895 (Lisów).'
where id = 'urban-cielniak';

update osoba set uwagi = uwagi || ' Ślub 1866 Goryń (akt 1, indeks): „Józefa Dróźdź”, córka Stanisława i Agnieszki Ciołek. W 1886 r. jeszcze żyła (urodzenie Agnieszki).'
where id = 'jozefa-drozd';

update osoba set pewnosc = 'pewne', ur_rok = 1873, ur_okolo = true,
  uwagi = 'Ojciec Jana. Syn Urbana i Józefy z Drożdżów. Ślub z Maryanną Wojtal 02.02.1898, Radom św. Jan (akt 41/1898, indeks). '
       || 'Zm. 15.12.1939 w Wierzbicy, 66 l. (ur. ok. 1873), pozostawił żonę Eleonorę z Mierzwów (akt 120/1939, skan FamilySearch). '
       || 'Z Eleonorą miał córki (1915, 1918), więc Maryanna zmarła przed ok. 1914 r. Urodzenia brak w indeksach (rodzina w 1879 r. w Radomiu, potem w par. Lisów).'
where id = 'grzegorz-cielniak';

update rodzic set pewnosc = 'pewne',
  uzasadnienie = 'Indeks ślubu 41/1898 Radom (syn Urbana i Józefy Drozd) i skan aktu zgonu 120/1939 Wierzbica (syn Urbana i Józefy z Drożdżów).'
where dziecko = 'grzegorz-cielniak';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:wierzbica:1939:Z:120', 'grzegorz-cielniak', 'zmarły', 'pewne', 'Grzegorz Cielniak, 66 l.'),
  ('skan:wierzbica:1939:Z:120', 'urban-cielniak', 'ojciec zmarłego', 'pewne', 'Urban.'),
  ('skan:wierzbica:1939:Z:120', 'jozefa-drozd', 'matka zmarłego', 'pewne', 'Józefa z Drożdżów.'),
  ('geneteka:goryn:1841:U:22', 'urban-cielniak', 'dziecko', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:goryn:1841:U:22', 'blazej-cielniak', 'ojciec', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:goryn:1841:U:22', 'franciszka-gorka', 'matka', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:goryn:1866:M:1', 'urban-cielniak', 'pan młody', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:goryn:1866:M:1', 'jozefa-drozd', 'panna młoda', 'prawdopodobne', 'Tylko indeks („Dróźdź”).'),
  ('geneteka:goryn:1866:M:1', 'blazej-cielniak', 'ojciec pana młodego', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:goryn:1866:M:1', 'franciszka-gorka', 'matka pana młodego', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:goryn:1866:M:1', 'stanislaw-drozdz', 'ojciec panny młodej', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:goryn:1866:M:1', 'agnieszka-ciolek', 'matka panny młodej', 'prawdopodobne', 'Tylko indeks.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set status = 'rozwiazane',
  wynik = '29.12.2026 (porcje 38–39): tak. Skan aktu zgonu 120/1939 Wierzbica: Grzegorz, 66 l., syn Urbana i Józefy z Drożdżów, wdowa Eleonora z Mierzwów; indeks ślubu 41/1898 Radom: Grzegorz, syn Urbana i Józefy Drozd, żeni się z Maryanną Wojtal (matką Jana ur. 1898). Jedna osoba.'
where id = 15;
