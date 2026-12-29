-- Porcja 05: zgony Klimerów w Wierzbicy (Geneteka, 29.12.2026 13:02).
-- Źródło: badania/geneteka/wyniki/D-07mz-7935-klimer-1860-1948-near.json

update osoba set zg_data = '1935-12-20', zg_rok = 1935, zg_miejsce = 'szczepanowka'
where id = 'feliks-klimer';

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('geneteka:wierzbica:1935:Z:80', 'indeks: akt zgonu',
   'Zgon Feliksa Klimera, Wierzbica 1935 (indeks Geneteki)', 1935, '80', 'wierzbica-rk', 'Szczepanówka', 'polski',
   '{"data_zgonu":"1935-12-20","imie":"Feliks","nazwisko":"Klimer","ojciec":"Roman","matka":"Karolina","ksiegi":"Archiwum Parafialne"}',
   'https://familysearch.org/ark:/61903/3:1:939V-YJS7-QF', '2026-12-29 13:02+01', 'browser',
   'Imiona rodziców zgodne ze skanem aktu ślubu 44/1895. Skan zgonu poda wiek (rok urodzenia) i być może wdowę.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, 'prawdopodobne', v.uz
from (values
  ('feliks-klimer', 'zmarły', 'Tylko indeks; imiona rodziców zgodne z aktem 44/1895, mieszkał w Szczepanówce jak córka Stanisława.'),
  ('roman-klimer', 'ojciec zmarłego', 'Tylko indeks.'),
  ('karolina-siwierska', 'matka zmarłego', 'Tylko indeks (bez nazwiska rodowego).')
) v(osoba, rola, uz)
join dokument d on d.klucz = 'geneteka:wierzbica:1935:Z:80';

update pytanie set tresc = 'Kim była pierwsza żona Feliksa Klimera? Kiedy zmarła Katarzyna z d. Bieniek?',
  jak_sprawdzic = 'Pierwszy ślub Feliksa ok. 1880–1894 (Ludwika Jarząbek?; indeks Wierzbicy 1878–1903 ich nie pokazał pod nazwiskiem Klimer, sprawdzić Jarząbek). '
               || 'Zgonu Katarzyny Klimer nie ma w indeksie zgonów 1915–1948: może zmarła przed 1915 (niezindeksowane) albo poza parafią.',
  wynik = 'Feliks zmarł 20.12.1935 w Szczepanówce (akt 80/1935, indeks).'
where osoba = 'feliks-klimer';
