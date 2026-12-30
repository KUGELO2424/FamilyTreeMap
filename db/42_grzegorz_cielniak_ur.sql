-- Porcja 42 (30.12.2026 rano): akt urodzenia Grzegorza Cielniaka, Goryń 11/1873 (skan, Szukajwarchiwach).
-- Odczyt: badania/skany/1873-goryn-U-11-grzegorz-cielniak.md.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:goryn:1873:U:11', 'akt urodzenia',
   'Akt urodzenia Grzegorza Cielniaka, Goryń 1873 (Wierzchowiny)', 1873, '11', 'Goryń rzymskokatolicka', 'Wierzchowiny', 'rosyjski',
   '{"data_urodzenia":"1873-03-06 (22 II st. st.; odczyt prawdopodobny)","dziecko":"Grzegorz","ojciec":"Urban Cielniak, sługa (?), z Wierzchowin","matka":"Józefa z domu Drozd, 20+ l.","swiadkowie":["Franciszek Św… (?), 24 l.","Stanisław (?) Majchrzak (?), 35 (?) l."],"chrzestni":["Łukasz Czech (?)","nieczytelne"],"skan":"AP Radom 58/132/0/1/49, skan 5 z 38; skorowidz skan 14"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2926666', '2026-12-30 09:00+01', 'browser',
   'Odczytane ze skanu (badania/skany/1873-goryn-U-11-grzegorz-cielniak.md); skan nieostry, dzień urodzenia odczytany z „dwadzieścia drugiego lutego (szóstego marca)”.');

update osoba set ur_data = '1873-03-06', ur_rok = 1873, ur_okolo = false, ur_miejsce = 'wierzchowiny', ur_miejsce_pewne = true,
  uwagi = coalesce(uwagi || ' ', '') || 'Akt urodzenia 11/1873 Goryń (skan): ur. 22 II (6 III) 1873 o 11 w nocy we Wierzchowinach, syn Urbana i Józefy z Drozdów (dzień – odczyt prawdopodobny).'
where id = 'grzegorz-cielniak';

update rodzic set uzasadnienie = coalesce(uzasadnienie || ' ', '') || 'Akt urodzenia 11/1873 Goryń (skan).'
where dziecko = 'grzegorz-cielniak';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:goryn:1873:U:11', 'grzegorz-cielniak', 'dziecko', 'pewne', 'Grzegorz, ur. Wierzchowiny.'),
  ('skan:goryn:1873:U:11', 'urban-cielniak', 'ojciec', 'pewne', 'Urban Cielniak, zgłaszający, z Wierzchowin.'),
  ('skan:goryn:1873:U:11', 'jozefa-drozd', 'matka', 'pewne', 'Józefa z domu Drozd.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;
