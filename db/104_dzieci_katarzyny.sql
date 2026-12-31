-- Porcja 104 (31.12.2026): dzieci Franciszka Kucharskiego z pierwszego małżeństwa z Katarzyną z Bulskich (Radom św. Jan):
-- Józef ur. 1415/1903, zm. 862/1905 (w indeksie Geneteki i na marginesie „Adam” – w treści aktu Józef), Jan zm. 762/1906,
-- Franciszka ur. 249/1894 (tylko indeks – rocznik 1894 bez skanów; dowód do istniejącego dokumentu indeksu).

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, ur_data, ur_rok, ur_okolo, ur_miejsce, zg_data, zg_rok, zg_miejsce, zyje, rod, pewnosc, uwagi) values
  ('jozef-kucharski-1903', 'Józef', 'Kucharski', null, 'M', '1903-11-04', 1903, false, 'radom', '1905-09-02', 1905, 'radom', false, '{kucharski}', 'pewne',
   'Syn Franciszka Kucharskiego (33 l.) i Katarzyny z Bulskich (32 l.), ur. 22.10/4.11.1903 o północy w Radomiu; chrzestni Sylwester Kucharski i Agrypina (?) Jakowska (Radom św. Jan 1415/1903, skan). Zm. 20.08/2.09.1905 o 3 po południu w Radomiu, „2 lata” (Radom św. Jan 862/1905, skan). Na marginesie aktu zgonu i w indeksie Geneteki wpisano „Adam” – w treści aktu wyraźnie „Iозефъ”, syn Franciszka i Katarzyny z Bulskich; innego dziecka w tym wieku nie znamy, więc to ten sam Józef. Przyrodni brat Józefa ur. 1910 (dziadka Ryszarda) – imię powtórzono.'),
  ('jan-kucharski-1900', 'Jan', 'Kucharski', null, 'M', null, 1900, true, 'radom', '1906-09-21', 1906, 'radom', false, '{kucharski}', 'pewne',
   'Syn Franciszka Kucharskiego i Katarzyny z Bulskich. Zm. 8/21.09.1906 o 8 wieczorem w Radomiu, „6 lat” (czyli ur. ok. 1900) (Radom św. Jan 762/1906, skan; indeks Geneteki błędnie podaje 21.10.1906). Zgłaszający: Jan Marcinek (?) – ten sam co chrzestny Marianny 1896 – i Józef Żuchowski (?). Aktu urodzenia jeszcze nie znaleziono (indeks Geneteki Kucharski × Bulska go nie pokazuje).'),
  ('franciszka-kucharska-1894', 'Franciszka', 'Kucharska', null, 'K', '1894-03-09', 1894, false, 'radom', null, null, null, false, '{kucharski}', 'prawdopodobne',
   'Według indeksu Geneteki: ur. 9.03.1894, Radom św. Jan 249/1894, rodzice Franciszek Kucharski i Katarzyna Bulska. Duplikat 1894 w AP Radom bez skanów – aktu nie widziałem. Dalsze losy nieznane.');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('jozef-kucharski-1903', 'franciszek-kucharski-1865', 'pewne', 'Akt urodzenia Radom 1415/1903 i akt zgonu 862/1905 (skany).'),
  ('jozef-kucharski-1903', 'katarzyna-kucharska-bujska', 'pewne', 'Akt urodzenia Radom 1415/1903: „Катаржины урожденной Бульской”, 32 l.'),
  ('jan-kucharski-1900', 'franciszek-kucharski-1865', 'pewne', 'Akt zgonu Radom 762/1906 (skan).'),
  ('jan-kucharski-1900', 'katarzyna-kucharska-bujska', 'pewne', 'Akt zgonu Radom 762/1906: matka Katarzyna z Bulskich.'),
  ('franciszka-kucharska-1894', 'franciszek-kucharski-1865', 'prawdopodobne', 'Indeks Geneteki U 249/1894 Radom św. Jan (Franciszek i Katarzyna Bulska); skanu brak.'),
  ('franciszka-kucharska-1894', 'katarzyna-kucharska-bujska', 'prawdopodobne', 'Indeks Geneteki U 249/1894 Radom św. Jan.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('skan:radom-jan:1903:U:1415', 'akt urodzenia',
   'Akt urodzenia Józefa Kucharskiego, syna Franciszka i Katarzyny z Bulskich, Radom św. Jan 1415/1903', 1903, '1415', 'Radom św. Jan', 'Radom', 'rosyjski',
   '{"spisano":"26 października / 8 listopada 1903, godz. 1 po południu, Radom","ojciec":"Franciszek Kucharski, robotnik z Radomia, 33 l.","swiadkowie":"Antoni Jakowski (?) i Karol Łutkowski (?), robotnicy z Radomia","urodzony":"22 października / 4 listopada 1903, o północy (godz. 12 w nocy), Radom","matka":"Katarzyna z Bulskich, 32 l.","imie":"Józef","chrzestni":"Sylwester Kucharski i Agrypina (?) Jakowska","chrzcil":"ks. Kołaczewski (?)"}',
   'Działo się w Radomiu 26 października (8 listopada) 1903 r. o 1 po południu. Stawił się Franciszek Kucharski, robotnik z Radomia, lat 33, w obecności Antoniego Jakowskiego (?) i Karola Łutkowskiego (?), robotników z Radomia, pełnoletnich, i okazał Nam dziecię płci męskiej, urodzone w Radomiu 22 października (4 listopada) tego roku o północy z jego prawowitej żony Katarzyny z Bulskich, lat 32. Dziecięciu temu na chrzcie świętym, udzielonym dziś przez ks. Kołaczewskiego (?), nadano imię Józef, a chrzestnymi byli Sylwester Kucharski i Agrypina (?) Jakowska. Akt ten obecnym niepiśmiennym przeczytano i przez Nas podpisano.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2930152', '{/skany/radom-jan_1903_U_1415.jpg}', '2026-12-31 12:28+01', 'browser',
   'AP Radom 58/156/0/1/90 (duplikat akt urodzonych 1903), skan 264 (druga strona galerii), lewa strona, akt środkowy. Chrzestny Sylwester Kucharski – nieznany krewny (może brat lub kuzyn Franciszka).'),
  ('skan:radom-jan:1905:Z:862', 'akt zgonu',
   'Akt zgonu Józefa (w indeksie: Adama) Kucharskiego, 2 l., syna Franciszka i Katarzyny z Bulskich, Radom św. Jan 862/1905', 1905, '862', 'Radom św. Jan', 'Radom', 'rosyjski',
   '{"spisano":"21 sierpnia / 3 września 1905, godz. 5 wieczorem, Radom","zglaszajacy":"Szymon Wesoł (?) i Adam Lech (?), robotnicy z Radomia","zgon":"wczoraj [20.08/2.09.1905], godz. 3 po południu, Radom","zmarly":"Józef („Iозефъ”) Kucharski, syn Franciszka i Katarzyny z Bulskich, 2 l.","margines":"Kucharski Adam, 2 l."}',
   'Działo się w Radomiu 21 sierpnia (3 września) 1905 r. o 5 wieczorem. Stawili się Szymon Wesoł (?) i Adam Lech (?), robotnicy z Radomia, pełnoletni, i oświadczyli, że wczoraj o 3 po południu zmarł w Radomiu Józef Kucharski, syn Franciszka i Katarzyny z Bulskich, 2 lata mający. Po naocznym przekonaniu się o zgonie Kucharskiego akt ten obecnym niepiśmiennym przeczytano i przez Nas podpisano. Ks. Fr. Turajewski (?).',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2930159', '{/skany/radom-jan_1905_Z_862.jpg}', '2026-12-31 12:30+01', 'browser',
   'AP Radom 58/156/0/1/97 (duplikat akt zaślubionych i zmarłych 1905), skan 170, prawa strona, drugi akt. Margines (i za nim Geneteka) podaje „Adam” – zapewne pomyłka pisarza (zgłaszający miał na imię Adam).'),
  ('skan:radom-jan:1906:Z:762', 'akt zgonu',
   'Akt zgonu Jana Kucharskiego, 6 l., syna Franciszka i Katarzyny z Bulskich, Radom św. Jan 762/1906', 1906, '762', 'Radom św. Jan', 'Radom', 'rosyjski',
   '{"spisano":"9/22 września 1906, godz. 4 po południu, Radom","zglaszajacy":"Jan Marcinek (?) i Józef Żuchowski (?), robotnicy z Radomia","zgon":"wczoraj [8/21.09.1906], godz. 8 wieczorem, Radom","zmarly":"Jan Kucharski, syn Franciszka i Katarzyny z Bulskich, 6 l."}',
   'Działo się w Radomiu 9 (22) września 1906 r. o 4 po południu. Stawili się Jan Marcinek (?) i Józef Żuchowski (?), robotnicy z Radomia, pełnoletni, i oświadczyli, że wczoraj o 8 wieczorem zmarł w Radomiu Jan Kucharski, syn Franciszka i Katarzyny z Bulskich, 6 lat mający. Po naocznym przekonaniu się o zgonie Kucharskiego akt ten obecnym niepiśmiennym przeczytano i przez Nas podpisano. Ks. Fr. Turajewski (?).',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2930161', '{/skany/radom-jan_1906_Z_762.jpg}', '2026-12-31 12:32+01', 'browser',
   'AP Radom 58/156/0/1/99 (duplikat akt zaślubionych i zmarłych 1906), skan 171, prawa strona, drugi akt.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('skan:radom-jan:1903:U:1415', 'jozef-kucharski-1903', 'urodzony', 'pewne', 'Józef, ur. 4.11.1903.'),
  ('skan:radom-jan:1903:U:1415', 'franciszek-kucharski-1865', 'ojciec', 'pewne', 'Franciszek Kucharski, robotnik, 33 l.'),
  ('skan:radom-jan:1903:U:1415', 'katarzyna-kucharska-bujska', 'matka', 'pewne', 'Katarzyna z Bulskich, 32 l.'),
  ('skan:radom-jan:1905:Z:862', 'jozef-kucharski-1903', 'zmarły', 'prawdopodobne', 'W treści „Iозефъ”, 2 l., syn Franciszka i Katarzyny z Bulskich; margines mówi „Adam”.'),
  ('skan:radom-jan:1905:Z:862', 'franciszek-kucharski-1865', 'ojciec zmarłego', 'pewne', 'Franciszek.'),
  ('skan:radom-jan:1905:Z:862', 'katarzyna-kucharska-bujska', 'matka zmarłego', 'pewne', 'Katarzyna z Bulskich (zm. 1.01.1904; w akcie nie zaznaczono, że nie żyje).'),
  ('skan:radom-jan:1906:Z:762', 'jan-kucharski-1900', 'zmarły', 'pewne', 'Jan, 6 l.'),
  ('skan:radom-jan:1906:Z:762', 'franciszek-kucharski-1865', 'ojciec zmarłego', 'pewne', 'Franciszek.'),
  ('skan:radom-jan:1906:Z:762', 'katarzyna-kucharska-bujska', 'matka zmarłego', 'pewne', 'Katarzyna z Bulskich.'),
  ('geneteka:radom-jan:1894-1906:franciszek-bulska', 'franciszka-kucharska-1894', 'urodzona', 'prawdopodobne', 'Indeks U 249/1894: ur. 9.03.1894, rodzice Franciszek i Katarzyna Bulska.'),
  ('geneteka:radom-jan:1894-1906:franciszek-bulska', 'jozef-kucharski-1903', 'urodzony', 'pewne', 'Indeks U 1415/1903 i Z 862/1905 („Adam”).'),
  ('geneteka:radom-jan:1894-1906:franciszek-bulska', 'jan-kucharski-1900', 'zmarły', 'pewne', 'Indeks Z 762/1906 (data w indeksie 21.10 – w akcie 21.09).')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set
  uwagi = uwagi || ' Porcja 104: dzieci z Katarzyną – Franciszka (indeks 249/1894), Marianna (1896), Jan (ok. 1900–1906), Józef (1903–1905). W 1903 r. chrzestnym syna był Sylwester Kucharski (krewny?).'
  where id = 'franciszek-kucharski-1865';
