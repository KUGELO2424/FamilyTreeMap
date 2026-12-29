-- Porcja 12: urodzenie Feliksy Niewiadomskiej (Geneteka, 29.12.2026 14:55), indeks bez skanu.
-- Źródło: badania/geneteka/wyniki/B-07mz-wszystkie-niewiadomska-feliksa-1858-1868.json.
-- Dopasowanie: imię, nazwisko, oboje rodzice z nazwiskiem rodowym matki i wieś zgodne z aktem ślubu 65/1882.

update osoba set ur_rok = 1865, ur_okolo = true, ur_miejsce = 'niechodzin',
  uwagi = 'Matka Józefy. Urodzona w Niechodzinie, parafia Ciechanów (akt urodzenia 4/1865, indeks; niski numer, więc przełom 1864 i 1865 r.). '
       || 'Ślub z Józefem Budzyńskim w 1882 r. w Ciechanowie (akt 65). Zmarła w 1920 r. w Regiminie, 56 lat (akt zgonu 53/1920, Lekowo, indeks: „domo Niewiadomska, pozostawiła męża Józefa”). '
       || 'Córka Szymona i Marianny z Iwońskich. Co najmniej dziesięcioro dzieci, ok. 1890–1912, wszystkie w Regiminie.'
where id = 'feliksa-niewiadomska';

update osoba set
  uwagi = 'Ojciec Feliksy Budzyńskiej. Mieszkał w Niechodzinie, parafia Ciechanów (akt urodzenia córki 4/1865 i jej ślubu 65/1882, indeksy). '
       || 'Żona Marianna z Iwońskich. Feliksa ur. ok. 1865, więc on ok. 1820–1845.'
where id = 'szymon-niewiadomski';

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('geneteka:ciechanow:1865:U:4', 'indeks: akt urodzenia',
   'Urodzenie Feliksy Niewiadomskiej, Ciechanów 1865 (indeks Geneteki)', 1865, '4', 'ciechanow-rk', 'Niechodzin', 'polski',
   '{"imie":"Feliksa","nazwisko":"Niewiadomska","ojciec":"Szymon","matka":"Marianna Iwońska","ksiegi":"AP Warszawa Oddział w Mławie"}',
   null, '2026-12-29 14:55+01', 'browser',
   'Indeks bez daty. Do 1867 r. akty pisano po polsku. Skan poda datę, wiek rodziców i zawód ojca.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, 'prawdopodobne', v.uz
from (values
  ('geneteka:ciechanow:1865:U:4', 'feliksa-niewiadomska', 'dziecko', 'Jedyny wynik 1858–1868; rodzice i wieś zgodni z aktem ślubu 65/1882, rok z wiekiem 56 lat w 1920.'),
  ('geneteka:ciechanow:1865:U:4', 'szymon-niewiadomski', 'ojciec', 'Wymieniony w indeksie.'),
  ('geneteka:ciechanow:1865:U:4', 'marianna-niewiadomska', 'matka', 'Wymieniona w indeksie z nazwiskiem rodowym Iwońska.')
) v(dok, osoba, rola, uz)
join dokument d on d.klucz = v.dok;

update pytanie set
  jak_sprawdzic = jak_sprawdzic || ' Urodzenie Feliksy już znalezione: akt 4/1865 Ciechanów (Niechodzin), indeks.'
where osoba = 'jozef-budzynski' and tresc like 'Skan aktu ślubu 65/1882%';

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet) values
  ('szymon-niewiadomski', 'Ślub Szymona Niewiadomskiego i Marianny Iwońskiej oraz ich pochodzenie',
   'Geneteka (mazowieckie): śluby Niewiadomski + Iwońska ok. 1840–1864, zacząć od parafii Ciechanów. Też inne dzieci pary w Niechodzinie (urodzenia Niewiadomski, matka Iwońska, 1840–1875).', 3);
