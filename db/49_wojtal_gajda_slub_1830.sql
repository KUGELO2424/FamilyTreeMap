-- Porcja 49 (30.12.2026): ślub Jana Wojtala i Petroneli Gajdzianki, Bukówno 3/1830 (skan) – rodzice obojga.
insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:bukowno:1830:M:3', 'akt ślubu',
   'Akt ślubu Jana Wojtala i Petroneli Gajdzianki, Bukówno 1830', 1830, '3', 'Bukówno rzymskokatolicka', 'Bukówno', 'polski',
   '{"data":"1830-02-15","pan_mlody":"Jan Woytal, młodzian, parobek w Młodyniach, 19 l., syn niegdy Mateusza i żyjącej Marty z Lipców (2° v. Sobkowiczowej ?)","panna_mloda":"Petronela Gajdzianka, 20 l., córka Jana i Franciszki z Baczyńskich, na gospodarstwie od strony plebańskiej w Bukównie","swiadkowie":["Wawrzyniec Woytal, gospodarz z Bukówna, 30 (?) l.","Franciszek Lipiec, gospodarz z Młodyń, 50 l."],"zapowiedzi":"24 i 31 I, 7 II 1830","zgoda":"ustna – ojciec panny Jan Gajda","skan":"AP Radom 58/128/0/1/12, skan 17"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2925931', '2026-12-30 10:00+01', 'browser',
   'Trop z Geneteki (S, Wojtala + Gajda 1825–1850). Odczyt: badania/skany/1830-bukowno-M-3-wojtal-gajda.md. Skorowidze ślubów Bukówna 1840–1842 bez Wojtali.');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('mateusz-wojtal', 'Mateusz', 'Wojtal', null, 'M', false, '{}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Ojciec Jana: akt ślubu 3/1830 Bukówno (skan) – „niegdy Mateusz Woytal”, zmarły przed 1830.'),
  ('marta-lipiec', 'Marta', 'Wojtal', 'Lipiec', 'K', false, '{}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Matka Jana: akt ślubu 3/1830 Bukówno (skan) – „Marta z Lipców”, żyjąca, powtórnego małżeństwa Sobkowiczowa (?), w Młodyniach. Świadek Franciszek Lipiec, 50 l., z Młodyń – zapewne krewny.'),
  ('jan-gajda', 'Jan', 'Gajda', null, 'M', false, '{}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Ojciec Petroneli: akt ślubu 3/1830 Bukówno (skan) – żył w 1830 (ustne zezwolenie), na gospodarstwie od strony plebańskiej w Bukównie.'),
  ('franciszka-baczynska', 'Franciszka', 'Gajda', 'Baczyńska', 'K', false, '{}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Matka Petroneli: akt ślubu 3/1830 Bukówno (skan) – „Franciszka z Baczyńskich”.');

update osoba set rod = (select rod from osoba where id = 'jozef-wojtal') where id in ('mateusz-wojtal', 'marta-lipiec', 'jan-gajda', 'franciszka-baczynska');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('jan-wojtala-1843', 'mateusz-wojtal', 'prawdopodobne', 'Akt ślubu 3/1830 Bukówno: Jan, 19 l., z Młodyń, syn Mateusza – ta sama para co rodzice Józefa 1843 (Jan Wojtala × Petronela z Gajdów, Młodynie).'),
  ('jan-wojtala-1843', 'marta-lipiec', 'prawdopodobne', 'Jak wyżej.'),
  ('petronela-gajda', 'jan-gajda', 'prawdopodobne', 'Akt ślubu 3/1830 Bukówno: Petronela Gajdzianka, córka Jana i Franciszki z Baczyńskich.'),
  ('petronela-gajda', 'franciszka-baczynska', 'prawdopodobne', 'Jak wyżej.');

insert into malzenstwo (a, b, data, rok, miejsce, pewnosc, uwagi) values
  ('mateusz-wojtal', 'marta-lipiec', null, null, null, 'prawdopodobne', 'Rodzice Jana (akt 3/1830 Bukówno). Mateusz zm. przed 1830; Marta wyszła powtórnie za Sobkowicza (?).'),
  ('jan-gajda', 'franciszka-baczynska', null, null, null, 'prawdopodobne', 'Rodzice Petroneli (akt 3/1830 Bukówno).');

update malzenstwo set data = '1830-02-15', rok = 1830, pewnosc = 'prawdopodobne',
  uwagi = 'Ślub Bukówno 15.02.1830 (akt 3/1830, skan): Jan Woytal, 19 l., parobek w Młodyniach × Petronela Gajdzianka, 20 l. Rodzice Józefa (akt 2/1843).'
where a = 'jan-wojtala-1843' and b = 'petronela-gajda';

update osoba set ur_rok = 1811, ur_okolo = true,
  uwagi = uwagi || ' Porcja 49: ślub 15.02.1830 Bukówno (akt 3, skan) – 19 l. (ur. ok. 1811), parobek w Młodyniach, syn zm. Mateusza i Marty z Lipców. W 1843 wiek „…trzy” = zapewne 33.'
where id = 'jan-wojtala-1843';

update osoba set ur_rok = 1810, ur_okolo = true,
  uwagi = uwagi || ' Porcja 49: ślub 15.02.1830 Bukówno (akt 3, skan) – 20 l. (ur. ok. 1810), córka Jana Gajdy i Franciszki z Baczyńskich. Wiek „20” w akcie 1843 to zapewne błąd odczytu/pisarza; 52 l. w 1869 – też zaniżone.'
where id = 'petronela-gajda';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:bukowno:1830:M:3', 'jan-wojtala-1843', 'pan młody', 'prawdopodobne', 'Jan Woytal, 19 l., Młodynie – para zgodna z aktem 2/1843.'),
  ('skan:bukowno:1830:M:3', 'petronela-gajda', 'panna młoda', 'prawdopodobne', 'Petronela Gajdzianka, 20 l.'),
  ('skan:bukowno:1830:M:3', 'mateusz-wojtal', 'ojciec pana młodego', 'pewne', 'Niegdy Mateusz Woytal.'),
  ('skan:bukowno:1830:M:3', 'marta-lipiec', 'matka pana młodego', 'pewne', 'Marta z Lipców, 2° v. Sobkowiczowa (?).'),
  ('skan:bukowno:1830:M:3', 'jan-gajda', 'ojciec panny młodej', 'pewne', 'Jan Gajda, wyraził zgodę ustnie.'),
  ('skan:bukowno:1830:M:3', 'franciszka-baczynska', 'matka panny młodej', 'pewne', 'Franciszka z Baczyńskich.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set status = 'rozwiazane',
  wynik = 'Ślub 15.02.1830 Bukówno (akt 3, skan): Jan Wojtal, 19 l. (ur. ok. 1811), syn Mateusza i Marty z Lipców × Petronela Gajdzianka, 20 l. (ur. ok. 1810), córka Jana i Franciszki z Baczyńskich. Urodzeń obojga nie szukano.'
where osoba = 'jan-wojtala-1843' and status = 'otwarte';

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet, status) values
  ('jan-wojtala-1843', 'Urodzenie Jana Wojtala (ok. 1811) i Petroneli Gajdy (ok. 1810); starsze rodzeństwo Józefa (1830–1842).',
   'Geneteka B Wojtal/Gajda 1805–1815 (Bukówno); Szukajwarchiwach 58/128 – skorowidze urodzeń Bukówna 1830–1842 (Walenty Wojtal, chrzestny 1869?). Zgon Mateusza Wojtala przed 1830.', 3, 'otwarte');
