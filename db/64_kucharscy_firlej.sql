-- Porcja 64 (30.12.2026): daty urodzenia i zgonu dziadków Ryszarda – Józefa i Marianny Kucharskich, Radom, cmentarz Firlej
-- (informacja od Grzegorza). Ich ur. 1910 i 1912 wyklucza kandydatów z porcji 51–53 (ślub 1923 z Wachnicką; Marianna Kominek ur. 1916).

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, parafia, uwagi) values
  ('radom-firlej', 'Radom – cmentarz na Firleju', 'cmentarz', 'Radom', 'Radom', 'mazowieckie', null,
   'Cmentarz Komunalny „Firlej” w Radomiu (Wincentów). Groby Józefa (†1990) i Marianny (†1995) Kucharskich.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('rodzina:grob-kucharskich-firlej', 'nagrobek', 'Grób Józefa i Marianny Kucharskich, Radom-Firlej (dane od rodziny)', 1995, null, null, 'Radom', 'polski',
   '{"wpisy":["Józef Kucharski ur. 1910-10-07 zm. 1990-05-01, Radom Firlej","Marianna Kucharski ur. 1912-04-07 zm. 1995-06-08, Radom Firlej"],"przekazal":"Grzegorz Kucharski"}',
   null, '2026-12-30 14:40+01', 'rodzina',
   'Przekazane 30.12.2026. Źródło danych (nagrobek albo wyszukiwarka grobów) nie podane. Nazwiska panieńskiego Marianny brak.');

update osoba set ur_data = '1910-10-07', ur_rok = 1910, ur_okolo = false,
  zg_data = '1990-05-01', zg_rok = 1990, zg_miejsce = 'radom', zyje = false,
  uwagi = uwagi || ' Porcja 64 (od Grzegorza): ur. 7.10.1910, zm. 1.05.1990, pochowany w Radomiu na Firleju. To wyklucza Józefa Jana × Wachnicką (ur. ok. 1900, ślub 1923).'
where id = 'jozef-kucharski';

update osoba set ur_data = '1912-04-07', ur_rok = 1912, ur_okolo = false,
  zg_data = '1995-06-08', zg_rok = 1995, zg_miejsce = 'radom', zyje = false,
  uwagi = uwagi || ' Porcja 64 (od Grzegorza): ur. 7.04.1912, zm. 8.06.1995, pochowana w Radomiu na Firleju. Wyklucza Mariannę Wachnicką (ur. ok. 1899) i Maryannę Kominek ur. 1916 w Tomaszowie.'
where id = 'marianna-kucharska';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, 'rodzina'::pewnosc, v.uz from (values
  ('rodzina:grob-kucharskich-firlej', 'jozef-kucharski', 'pochowany', 'ur. 7.10.1910, zm. 1.05.1990.'),
  ('rodzina:grob-kucharskich-firlej', 'marianna-kucharska', 'pochowana', 'ur. 7.04.1912, zm. 8.06.1995.')
) v(dok, osoba, rola, uz) join dokument d on d.klucz = v.dok;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 64: daty od Grzegorza – Józef 7.10.1910–1.05.1990, Marianna 7.04.1912–8.06.1995, oboje Radom-Firlej. Kandydatki Wachnicka i Kominek ur. 1916 odpadają; para z Kiedrzyna 1940 (Józef × Marianna Kominek) tylko jeśli istnieje Marianna Kominek ur. 1912.'
where id = 10;

-- Akt urodzenia Józefa: Radom św. Jan 1422/1910 (duplikat, AP Radom 58/156/0/1/108, skan 276 z 362), odczytany w przeglądarce.
insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:radom-jan:1910:U:1422', 'akt urodzenia', 'Akt urodzenia Józefa Kucharskiego, Radom św. Jan 1422/1910', 1910, '1422', 'Radom św. Jan', 'Radom', 'rosyjski',
   '{"spisano":"25.09/8.10.1910, Radom","dziecko":"Józef","urodzony":"7.10.1910 (wczoraj, „7.X” dopisane nad linią), godz. 14, Radom","ojciec":"Franciszek Kucharski, robotnik z Radomia, 42 l.","matka":"Waleria z Herników (Хернікъ), 30 l.","swiadkowie":"Jan Wierzba(?) i Walenty Durka(?), robotnicy z Radomia","chrzestni":"Jan Wierzba(?) i Petronela Sie…(?) (nieczytelne)","chrzcil":"ks. Kowalewski(?)","adnotacja":"pieczątka: Kucharski Józef zmarł w Radomiu 01 maja 1990, akt zgonu USC Radom nr 893/1990"}',
   'Działo się w Radomiu 25 września / 8 października 1910 r. Stawił się Franciszek Kucharski, robotnik z Radomia, lat 42, w obecności dwóch robotników z Radomia i okazał nam dziecię płci męskiej urodzone w Radomiu wczoraj [7.10] o godzinie drugiej po południu z jego prawowitej żony Walerii z Herników, lat 30. Dziecięciu nadano na chrzcie imię Józef. Akt przeczytano niepiśmiennym obecnym i przez nas podpisano. Na marginesie pieczątka USC: zmarł w Radomiu 1.05.1990, akt 893/1990.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2930170', '2026-12-30 14:33+01', 'browser',
   'Skan tylko oglądany. Adnotacja o zgonie 1.05.1990 i data 7.10.1910 zgadzają się z danymi od rodziny – identyfikacja pewna. Nazwiska świadków i chrzestnych odczytane niepewnie. Odrzucony kandydat: 1556/1910 Józef z Kiedrzyna (ojciec Franciszek, matka Ludwika Szczęsna), ur. 28.10.1910, zm. 1980 (USC Gózd).');

-- Ślub siostry Józefa: Radom św. Jan 115/1913 (AP Radom 58/156/0/1/114, skan 36 z 240), odczytany w przeglądarce.
-- Zgon ojca: Radom św. Jan 584/1936 (AP Radom 58/156/0/1/163, skan 103 z 137), odczytany w przeglądarce.
insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:radom-jan:1913:M:115', 'akt ślubu', 'Akt ślubu Adama Kundysa i Marianny Kucharskiej, Radom św. Jan 115/1913', 1913, '115', 'Radom św. Jan', 'Radom', 'rosyjski',
   '{"data":"kwiecień 1913 (zapowiedzi 6, 13 i 20 kwietnia), godz. 16","pan_mlody":"Adam Kundys, kawaler, 26 l., ur. w Gębarzowie(?) par. Skaryszew, przypisany do wsi Trablice, syn Andrzeja i Józefy z Świtków","panna_mloda":"Marianna Kucharska, panna, 17 l., ur. i zamieszkała w Radomiu, przypisana do ksiąg ludności stałej magistratu Radomia, córka Franciszka i Walerii z Herników","swiadkowie":"Tomasz Kościelny(?), służący, 39 l., i Jan Wlazło, robotnik z Radomia","zgoda":"rodziców panny młodej, ustna"}',
   'Działo się w Radomiu [kwiecień] 1913 r. o 4 po południu. W obecności świadków Tomasza Kościelnego (?), służącego, 39 l., i Jana Wlazło, robotnika z Radomia, zawarto religijny związek małżeński między Adamem Kundysem, kawalerem, synem Andrzeja i Józefy z Świtków, ur. w Gębarzowie (?) parafii Skaryszew, przypisanym do wsi Trablice, 26 l., a Marianną Kucharską, panną, urodzoną i mieszkającą w Radomiu, przypisaną do magistratu miasta Radomia, córką Franciszka i Walerii z Herników, 17 l. Ślub poprzedziły trzy zapowiedzi 6, 13 i 20 kwietnia. Zgoda rodziców panny młodej wyrażona ustnie.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/3407689', '2026-12-30 14:48+01', 'browser',
   'Znaleziony przez Geneteka (S, Hernik Waleria 1890–1915). Skan tylko oglądany. Dokładny dzień ślubu i część nazwisk (świadek, wieś urodzenia pana młodego) odczytane niepewnie.'),
  ('skan:radom-jan:1936:Z:584', 'akt zgonu', 'Akt zgonu Franciszka Kucharskiego, Radom św. Jan 584/1936', 1936, '584', 'Radom św. Jan', 'Radom', 'polski',
   '{"spisano":"26.10.1936, godz. 15","zmarl":"24.10.1936, godz. 7, Radom, ul. Mleczna","zmarly":"Franciszek Kucharski, ur. 1865 w parafii Wsola(?), przynależny do gminy Zakrzew(?)","rodzice":"Józef i Magdalena z Bocheńskich","zona":"Walerja z Herników (żyje)","zglaszajacy":"Józef Kucharski, giser, i Aleksander Dymek, cieśla, obaj pełnoletni z Radomia","podpisy":"Aleksander Dymek, Józef Kucharski"}',
   'Działo się w kancelarii parafialnej św. Jana w Radomiu 26 października 1936 r. o godz. 15. Stawili się świadkowie Józef Kucharski, giser, i Aleksander Dymek, cieśla, obaj pełnoletni z Radomia, i oświadczyli, że 24 października br. o godz. 7 zmarł w Radomiu przy ulicy Mlecznej Franciszek Kucharski, syn Józefa i Magdaleny z Bocheńskich, urodzony w parafii Wsola (?) w 1865 r., przynależny do gminy Zakrzew (?); pozostała żona Walerja z Herników. Akt przeczytano i podpisano.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/26426344', '2026-12-30 15:00+01', 'browser',
   'Znaleziony przez Geneteka (Z, Kucharski Franciszek 1910–1950). Skan tylko oglądany. Żona „Walerja z Herników” łączy akt z 1422/1910. Zgłaszający Józef Kucharski, giser – najpewniej syn (ur. 1910), ale akt nie podaje pokrewieństwa. Nazwy parafii urodzenia i gminy odczytane niepewnie.'),
  ('geneteka:radom-jan:U:kucharski-hernik', 'indeks urodzeń', 'Geneteka: dzieci Franciszka Kucharskiego i Walerii Hernik, Radom św. Jan 1905–1916', 1916, null, 'Radom św. Jan', 'Radom', 'polski',
   '{"wiersze":[{"rok":1905,"akt":415,"imie":"Stanisław"},{"rok":1907,"akt":989,"imie":"Zofia"},{"rok":1910,"akt":1422,"imie":"Józef"},{"rok":1916,"akt":476,"imie":"Antoni","matka":"Walerya Hernik"}]}', null,
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=B&w=07mz&rid=B&search_lastname=Kucharski&search_name=&search_lastname2=Hernik&search_name2=&from_date=1895&to_date=1925', '2026-12-30 14:42+01', 'browser',
   'Wszystkie w Radomiu. Starszej córki Marianny (ur. ok. 1896) w indeksie nie ma; ślubu Franciszka z Walerią także nie (S, mazowieckie, 1885–1912).');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('franciszek-kucharski-1865', 'Franciszek', 'Kucharski', null, 'M', false, '{kucharski}', 'pewne', null, 1865, true, null, false, '1936-10-24', 1936, 'radom',
   'Ojciec Józefa (akt ur. Radom św. Jan 1422/1910: robotnik z Radomia, 42 l.). Zm. 24.10.1936 w Radomiu, ul. Mleczna (akt 584/1936): ur. 1865 w parafii Wsola (?), syn Józefa i Magdaleny z Bocheńskich, mąż Walerji z Herników. Rok urodzenia: akt zgonu 1865, wiek w 1910 wskazywałby ok. 1868.'),
  ('waleria-kucharska-hernik', 'Waleria', 'Kucharska', 'Hernik', 'K', false, '{kucharski}', 'pewne', null, 1880, true, null, false, null, null, null,
   'Matka Józefa (akt 1422/1910: „urodzona Hernik”, 30 l.). Żyła w październiku 1936 (wdowa po Franciszku, akt 584/1936). Wiek 30 l. w 1910 kłóci się z córką Marianną ur. ok. 1896 – może była starsza. Kandydatka (niepołączona): Walerya Hernik, córka Ludwika i Tekli Nosowskiej, żona Jana Terlickiego od 1893 (Radom 156/1893).'),
  ('jozef-kucharski-ojciec-franciszka', 'Józef', 'Kucharski', null, 'M', false, '{kucharski}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Ojciec Franciszka wg aktu zgonu Radom św. Jan 584/1936 (dane od zgłaszających).'),
  ('magdalena-kucharska-bochenska', 'Magdalena', 'Kucharska', 'Bocheńska', 'K', false, '{kucharski}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Matka Franciszka wg aktu zgonu Radom św. Jan 584/1936 („z Bocheńskich”).'),
  ('marianna-kundys-kucharska', 'Marianna', 'Kundys', 'Kucharska', 'K', false, '{kucharski}', 'pewne', null, 1896, true, 'radom', true, null, null, null,
   'Siostra Józefa: córka Franciszka i Walerii z Herników, ur. w Radomiu ok. 1896 (17 l. w 1913). Ślub z Adamem Kundysem z Trablic: Radom św. Jan 115/1913 (skan).'),
  ('stanislaw-kucharski-1905', 'Stanisław', 'Kucharski', null, 'M', false, '{kucharski}', 'prawdopodobne', null, 1905, false, 'radom', true, null, null, null,
   'Brat Józefa wg indeksu Geneteki: Radom św. Jan 415/1905 (ojciec Franciszek, matka Waleria Hernik).'),
  ('zofia-kucharska-1907', 'Zofia', 'Kucharska', null, 'K', false, '{kucharski}', 'prawdopodobne', null, 1907, false, 'radom', true, null, null, null,
   'Siostra Józefa wg indeksu Geneteki: Radom św. Jan 989/1907 (ojciec Franciszek, matka Waleria Hernik).'),
  ('antoni-kucharski-1916', 'Antoni', 'Kucharski', null, 'M', false, '{kucharski}', 'prawdopodobne', null, 1916, false, 'radom', true, null, null, null,
   'Brat Józefa wg indeksu Geneteki: Radom św. Jan 476/1916 (ojciec Franciszek, matka Walerya Hernik).');

update osoba set ur_miejsce = 'radom', ur_miejsce_pewne = true,
  uwagi = uwagi || ' Akt urodzenia Radom św. Jan 1422/1910 (skan): syn Franciszka (42 l.) i Walerii z Herników (30 l.), z adnotacją o zgonie 1.05.1990 (USC Radom 893/1990). W 1936 prawdopodobnie giser (zgłaszał zgon ojca, akt 584/1936).'
where id = 'jozef-kucharski';

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('jozef-kucharski', 'franciszek-kucharski-1865', 'pewne', 'Akt urodzenia Radom św. Jan 1422/1910; adnotacja o zgonie 1.05.1990 potwierdza tożsamość.'),
  ('jozef-kucharski', 'waleria-kucharska-hernik', 'pewne', 'Akt urodzenia Radom św. Jan 1422/1910; adnotacja o zgonie 1.05.1990 potwierdza tożsamość.'),
  ('franciszek-kucharski-1865', 'jozef-kucharski-ojciec-franciszka', 'prawdopodobne', 'Akt zgonu Radom św. Jan 584/1936 (mąż Walerji z Herników).'),
  ('franciszek-kucharski-1865', 'magdalena-kucharska-bochenska', 'prawdopodobne', 'Akt zgonu Radom św. Jan 584/1936 (mąż Walerji z Herników).'),
  ('marianna-kundys-kucharska', 'franciszek-kucharski-1865', 'pewne', 'Akt ślubu Radom św. Jan 115/1913: córka Franciszka i Walerii z Herników.'),
  ('marianna-kundys-kucharska', 'waleria-kucharska-hernik', 'pewne', 'Akt ślubu Radom św. Jan 115/1913: córka Franciszka i Walerii z Herników.'),
  ('stanislaw-kucharski-1905', 'franciszek-kucharski-1865', 'prawdopodobne', 'Indeks Geneteki, Radom 415/1905.'),
  ('stanislaw-kucharski-1905', 'waleria-kucharska-hernik', 'prawdopodobne', 'Indeks Geneteki, Radom 415/1905.'),
  ('zofia-kucharska-1907', 'franciszek-kucharski-1865', 'prawdopodobne', 'Indeks Geneteki, Radom 989/1907.'),
  ('zofia-kucharska-1907', 'waleria-kucharska-hernik', 'prawdopodobne', 'Indeks Geneteki, Radom 989/1907.'),
  ('antoni-kucharski-1916', 'franciszek-kucharski-1865', 'prawdopodobne', 'Indeks Geneteki, Radom 476/1916.'),
  ('antoni-kucharski-1916', 'waleria-kucharska-hernik', 'prawdopodobne', 'Indeks Geneteki, Radom 476/1916.');

insert into malzenstwo (a, b, data, rok, miejsce, pewnosc, uwagi) values
  ('franciszek-kucharski-1865', 'waleria-kucharska-hernik', null, null, null, 'pewne',
   'Akty 1422/1910 („prawowita żona”), 115/1913 i 584/1936 (wdowa). Ślubu nie ma w Geneteka (S, mazowieckie, Kucharski Franciszek 1885–1912; × Hernik; × Terlicka). Córka Marianna ur. ok. 1896 – ślub zapewne ok. 1895.'),
  ('jozef-kucharski-ojciec-franciszka', 'magdalena-kucharska-bochenska', null, null, null, 'prawdopodobne',
   'Rodzice Franciszka (akt zgonu 584/1936). Ślubu brak w Geneteka (S, Kucharski Józef × Bocheńska 1835–1870).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:radom-jan:1910:U:1422', 'jozef-kucharski', 'urodzony', 'pewne', 'ur. 7.10.1910 w Radomiu; adnotacja: zm. 1.05.1990, USC Radom 893/1990.'),
  ('skan:radom-jan:1910:U:1422', 'franciszek-kucharski-1865', 'ojciec', 'pewne', 'Robotnik z Radomia, 42 l.'),
  ('skan:radom-jan:1910:U:1422', 'waleria-kucharska-hernik', 'matka', 'pewne', 'Z Herników, 30 l.'),
  ('skan:radom-jan:1913:M:115', 'marianna-kundys-kucharska', 'panna młoda', 'pewne', '17 l., ur. i zam. w Radomiu.'),
  ('skan:radom-jan:1913:M:115', 'franciszek-kucharski-1865', 'ojciec panny młodej', 'pewne', 'Zgoda rodziców ustna – żył w 1913.'),
  ('skan:radom-jan:1913:M:115', 'waleria-kucharska-hernik', 'matka panny młodej', 'pewne', '„urodzona Hernik”.'),
  ('skan:radom-jan:1936:Z:584', 'franciszek-kucharski-1865', 'zmarły', 'pewne', 'Zm. 24.10.1936, ur. 1865, mąż Walerji z Herników.'),
  ('skan:radom-jan:1936:Z:584', 'waleria-kucharska-hernik', 'żona zmarłego', 'pewne', 'Pozostała żona Walerja z Herników.'),
  ('skan:radom-jan:1936:Z:584', 'jozef-kucharski-ojciec-franciszka', 'ojciec zmarłego', 'prawdopodobne', 'Dane rodziców od zgłaszających.'),
  ('skan:radom-jan:1936:Z:584', 'magdalena-kucharska-bochenska', 'matka zmarłego', 'prawdopodobne', 'Z Bocheńskich.'),
  ('skan:radom-jan:1936:Z:584', 'jozef-kucharski', 'zgłaszający', 'prawdopodobne', 'Józef Kucharski, giser z Radomia – najpewniej syn; akt nie podaje pokrewieństwa.'),
  ('geneteka:radom-jan:U:kucharski-hernik', 'stanislaw-kucharski-1905', 'urodzony', 'prawdopodobne', 'Radom 415/1905.'),
  ('geneteka:radom-jan:U:kucharski-hernik', 'zofia-kucharska-1907', 'urodzona', 'prawdopodobne', 'Radom 989/1907.'),
  ('geneteka:radom-jan:U:kucharski-hernik', 'antoni-kucharski-1916', 'urodzony', 'prawdopodobne', 'Radom 476/1916.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 64: Józef z Kiedrzyna (1556/1910, ur. 28.10.1910, zm. 1980) to inna osoba, więc para z Kiedrzyna 1940 (Józef × Marianna Kominek) raczej nie dotyczy naszej rodziny. Następny krok: akt zgonu Marianny Kucharskiej 1995 albo akt ślubu Józefa (ok. 1935–1941, Radom – fara lub parafie Opieki NMP, NSPJ).'
where id = 10;

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (60, 'franciszek-kucharski-1865', 'Gdzie i kiedy urodził się Franciszek Kucharski (ok. 1865, parafia Wsola?) i kiedy poślubił Walerię Hernik?',
   'Akt zgonu 584/1936 podaje parafię urodzenia Wsola (?) i gminę Zakrzew (?) – odczyt niepewny. Sprawdzić, czy Wsola była parafią (inaczej Jedlińsk lub Zakrzew), i przejrzeć skany urodzeń 1864–1866. Ślub z Walerią: Geneteka go nie ma; przejrzeć skorowidze ślubów fary radomskiej 1893–1897 (jednostki 2930136–2930139).', 2, 'otwarte'),
  (61, 'waleria-kucharska-hernik', 'Skąd pochodziła Waleria z Herników i kiedy zmarła?',
   'Żyła w 1936. Kandydatka: Walerya Hernik, córka Ludwika i Tekli Nosowskiej (ślub z Janem Terlickim, Radom 156/1893) – niepołączona. Szukać zgonu Walerii Kucharskiej w Radomiu po 1936.', 3, 'otwarte');

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Geneteka (15:07): parafia Wsola istnieje w indeksie (np. 1861–1862), a nazwisko Hernik jest częste we wsiach parafii Wsola (Lesiów, Wólka Lesiowska, Wielogóra) – odczyt „Wsola” wydaje się trafny. Urodzenia Franciszka 1863–1867 w indeksie brak – sprawdzić, które lata Wsoli są zindeksowane, i ewentualnie skany (Szukajwarchiwach/Metryki).'
where id = 60;
update pytanie set jak_sprawdzic = jak_sprawdzic || ' Hernikowie licznie w parafii Wsola (Geneteka 1861–1862) – zapewne stamtąd. Urodzenia Walerii/Waleryi Hernik 1855–1885 w Geneteka brak.'
where id = 61;
