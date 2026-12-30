-- Porcja 50 (30.12.2026): urodzenia Petroneli Gajdy (Bukówno 12/1810) i Jana Wojtala (Bukówno 5/1811), skany.
insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, parafia, uwagi) values
  ('bukowno', 'Bukówno', 'wieś', null, 'białobrzeski', 'mazowieckie', 'Bukówno', 'Siedziba parafii (AP Radom 58/128). Gmina i położenie do sprawdzenia.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:bukowno:1810:U:12', 'akt urodzenia', 'Akt urodzenia Petroneli Gajdy, Bukówno 1810', 1810, '12', 'Bukówno rzymskokatolicka', 'Bukówno', 'polski',
   '{"data_aktu":"1810-10-18","urodzenie":"18 X 1810, Bukówno","ojciec":"Jan Gayda, gospodarz w Bukównie, 32 l.","matka":"Franciszka z Baczeńskich, 30 l.","swiadkowie":["Andrzej Tondera, gospodarz w Bukównie","Jan Sobaski (?), gospodarz w Bukównie"],"skan":"AP Radom 58/128/0/1/1, skan 4"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2925920', '2026-12-30 10:10+01', 'browser',
   'Trop z Geneteki (B, Gajda Petronela 1800–1820). Odczyt: badania/skany/1810-1811-bukowno-U-gajda-wojtal.md.'),
  ('skan:bukowno:1811:U:5', 'akt urodzenia', 'Akt urodzenia Jana Wojtala, Bukówno 1811', 1811, '5', 'Bukówno rzymskokatolicka', 'Młodynie', 'polski',
   '{"data_aktu":"1811-02-07 (?)","ojciec":"Mattheusz Woytal, gospodarz w Młodyniach, 30 l.","matka":"Marta z Lipców, 27 l.","swiadkowie":["Józef Chmielowski (?), parobek w Młodyniach, 38 l.","Wincenty Ranek (?), 42 l."],"skan":"AP Radom 58/128/0/1/1, skany 10–11"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2925920', '2026-12-30 10:05+01', 'browser',
   'Trop z Geneteki (B, Wojtal 1800–1820). Dzień urodzenia nieodczytany. Odczyt: badania/skany/1810-1811-bukowno-U-gajda-wojtal.md.');

update osoba set ur_data = '1810-10-18', ur_rok = 1810, ur_okolo = false, ur_miejsce = 'bukowno', ur_miejsce_pewne = true,
  pewnosc = 'pewne',
  uwagi = uwagi || ' Porcja 50: ur. 18.10.1810 Bukówno (akt 12/1810, skan) – córka Jana Gajdy (32 l.) i Franciszki z Baczeńskich (30 l.).'
where id = 'petronela-gajda';

update osoba set ur_rok = 1811, ur_okolo = false, ur_miejsce = 'mlodynie', ur_miejsce_pewne = true,
  pewnosc = 'pewne',
  uwagi = uwagi || ' Porcja 50: ur. ok. 6–7.02.1811 Młodynie (akt 5/1811 Bukówno, skan; akt spisany ok. 7 II) – syn Mateusza Woytala (30 l.) i Marty z Lipców (27 l.).'
where id = 'jan-wojtala-1843';

update osoba set ur_rok = 1781, ur_okolo = true,
  uwagi = uwagi || ' Porcja 50: w 1811 gospodarz w Młodyniach, 30 l. (ur. ok. 1781).' where id = 'mateusz-wojtal';
update osoba set ur_rok = 1784, ur_okolo = true,
  uwagi = uwagi || ' Porcja 50: w 1811 – 27 l. (ur. ok. 1784).' where id = 'marta-lipiec';
update osoba set ur_rok = 1778, ur_okolo = true,
  uwagi = uwagi || ' Porcja 50: w 1810 gospodarz w Bukównie, 32 l. (ur. ok. 1778).' where id = 'jan-gajda';
update osoba set ur_rok = 1780, ur_okolo = true, nazwisko_rodowe = 'Baczeńska',
  uwagi = uwagi || ' Porcja 50: w 1810 – 30 l. (ur. ok. 1780); w akcie 1810 „Baczeńska”, w 1830 „Baczyńska”.' where id = 'franciszka-baczynska';

update rodzic set pewnosc = 'pewne', uzasadnienie = uzasadnienie || ' Potwierdzone aktem urodzenia 5/1811 (skan).'
where dziecko = 'jan-wojtala-1843' and rodzic in ('mateusz-wojtal', 'marta-lipiec');
update rodzic set pewnosc = 'pewne', uzasadnienie = uzasadnienie || ' Potwierdzone aktem urodzenia 12/1810 (skan).'
where dziecko = 'petronela-gajda' and rodzic in ('jan-gajda', 'franciszka-baczynska');
update malzenstwo set pewnosc = 'pewne', miejsce = 'bukowno' where a = 'jan-wojtala-1843' and b = 'petronela-gajda';
update malzenstwo set pewnosc = 'pewne' where (a, b) in (('mateusz-wojtal', 'marta-lipiec'), ('jan-gajda', 'franciszka-baczynska'));

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:bukowno:1810:U:12', 'petronela-gajda', 'dziecko', 'pewne', 'Petronella, córka Jana i Franciszki Gaydów; wiek zgodny z aktem ślubu 1830.'),
  ('skan:bukowno:1810:U:12', 'jan-gajda', 'ojciec', 'pewne', 'Jan Gayda, gospodarz w Bukównie, 32 l.'),
  ('skan:bukowno:1810:U:12', 'franciszka-baczynska', 'matka', 'pewne', 'Franciszka z Baczeńskich, 30 l.'),
  ('skan:bukowno:1811:U:5', 'jan-wojtala-1843', 'dziecko', 'pewne', 'Jan, syn Mateusza i Marty Woytalów, Młodynie; wiek zgodny z aktem ślubu 1830.'),
  ('skan:bukowno:1811:U:5', 'mateusz-wojtal', 'ojciec', 'pewne', 'Mattheusz Woytal, gospodarz w Młodyniach, 30 l.'),
  ('skan:bukowno:1811:U:5', 'marta-lipiec', 'matka', 'pewne', 'Marta z Lipców, 27 l.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set tresc = 'Starsze rodzeństwo Józefa (1830–1842); zgon Mateusza Wojtala (1811–1830); śluby Mateusza z Martą Lipiec i Jana Gajdy z Franciszką Baczeńską (przed 1810).',
  jak_sprawdzic = 'Urodzenia Jana (1811) i Petroneli (1810) znalezione (porcja 50). Dalej: Geneteka Z Wojtal 1811–1830 Bukówno; S Wojtal × Lipiec i Gajda × Baczeńska ok. 1795–1810 (księgi Bukówna sprzed 1810 – sprawdzić zasób); skorowidze urodzeń Bukówna 1830–1842.'
where osoba = 'jan-wojtala-1843' and status = 'otwarte';
