-- Porcja 95 (30–31.12.2026): Kucharscy z Wielogóry (parafia Wsola) – trzy pokolenia przed Franciszkiem zm. 1936.
-- Trop z porcji 94: Józef Kucharski × Katarzyna Majewska (Wielogóra), rodzice Franciszka ur. 1869 (kandydat).
-- Geneteka (ręcznie, przerwa 120 s, log: badania/geneteka/README.md) dała śluby 1862, 1826 i 1793; skany 1826, 1839 i 1862
-- z duplikatów Wsoli (AP Radom, zespół 58/174) odczytane i pobrane (pobierz.mjs, podpis drzewo-genealogia/1.0, przerwa 25–30 s).
-- Szczegóły: badania/skany/1826-1862-wsola-kucharscy-wielogora.md.
--
-- Łańcuch: Kajetan × Klara Wójcik (1793) → Piotr (ur. ok. 1805) × Petronella Struszcz/Stróżek (1826) → Józef (ur. 9.08.1839)
--   × Katarzyna Majewska (1862) → Franciszek (ur. 24.01.1869) – a Franciszek 1869 to tylko kandydat na naszego Franciszka zm. 1936
--   (akt zgonu podaje matkę Magdalenę z Bocheńskich). Dlatego połączenie Józefa z drzewa z Piotrem jest 'niepewne'.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, parafia, uwagi) values
  ('wielogora', 'Wielogóra', 'wieś', 'Jedlińsk', 'radomski', 'mazowieckie', 'Wsola',
   'Wieś w parafii Wsola; w XIX w. siedziba gminy Wielogóra (pow. radomski). Gniazdo Kucharskich co najmniej od 1793 r.'),
  ('wsola', 'Wsola', 'wieś', 'Jedlińsk', 'radomski', 'mazowieckie', 'Wsola',
   'Wieś parafialna (parafia rzymskokatolicka Wsola, dekanat jedliński). Akta: AP Radom, zespół 58/174.');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, ur_rok, ur_okolo, ur_miejsce, zyje, rod, pewnosc, uwagi) values
  ('kajetan-kucharski-wielogora', 'Kajetan', 'Kucharski', null, 'M', 1770, true, null, false, '{kucharski}', 'prawdopodobne',
   'Włościanin w Wielogórze (parafia Wsola). Ślub z Klarą Wójcik w Wsoli w 1793 r. (indeks Geneteki, akt sprzed 1810 – nie oglądany). Rok urodzenia szacowany ze ślubu. W 1826 r. żył z żoną w Wielogórze (akt ślubu syna Piotra 9/1826). Dzieci: Anna (ślub 1811 z Wawrzyńcem Szczepańskim) i Piotr (ur. ok. 1805). Kajetanowie żeniący się w Wsoli w 1813 (z Franciszką Szczepańską) i 1816 (z Teklą Król) to inne osoby – Klara jeszcze żyła.'),
  ('klara-kucharska-wojcik', 'Klara', 'Kucharska', 'Wójcik', 'K', 1773, true, null, false, '{kucharski}', 'prawdopodobne',
   'Żona Kajetana Kucharskiego, ślub w Wsoli 1793 (indeks Geneteki). Nazwisko panieńskie z indeksów ślubów 1793 i 1/1811 (córka Anna). Żyła w 1826 r. w Wielogórze.'),
  ('piotr-kucharski-wielogora', 'Piotr', 'Kucharski', null, 'M', 1805, true, 'wielogora', false, '{kucharski}', 'pewne',
   'Urodzony w Wielogórze, syn Kajetana i Klary; rolnik. W 1826 r. „lat dwadzieścia”, w 1839 r. „34 lata” – ur. ok. 1805. Ślub w Wsoli 31.01.1826 z Petronellą Struszczanką (9/1826). Syn Józef ur. 9.08.1839 (42/1839). Zmarł przed 26.11.1862 („niegdy Piotra” w akcie ślubu syna 12/1862); zgonów Wsoli nie ma w Genetece – data do ustalenia ze skorowidzów zgonów 1839–1862.'),
  ('petronella-kucharska-strozek', 'Petronella', 'Kucharska', 'Stróżek', 'K', 1807, true, 'wielogora', false, '{kucharski}', 'pewne',
   'Córka Macieja i Jadwigi z Wielogóry. Nazwisko zapisywane różnie: „Struszczanka” (1826; indeks Geneteki: Struszcz), „ze Stróżków” (1839), „ze Stróżków” (1862; indeks: Stróżka). W 1826 r. 18 lat – ur. ok. 1807. Zmarła przed 26.11.1862 (prawdopodobnie – „niegdy Piotra i Petronelli”). W 1839 r. Petronella Kucharska była też chrzestną Ludwiki Goralskiej (85/1839).');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('piotr-kucharski-wielogora', 'kajetan-kucharski-wielogora', 'pewne', 'Akt ślubu Wsola 9/1826: Piotr urodzony w Wielogórze „z Kajetana i Klary małżonków Kucharskich”.'),
  ('piotr-kucharski-wielogora', 'klara-kucharska-wojcik', 'prawdopodobne', 'Akt ślubu Wsola 9/1826 podaje matkę Klarę bez nazwiska; nazwisko Wójcik z indeksów Geneteki (ślub 1793, ślub córki Anny 1/1811).'),
  ('jozef-kucharski-ojciec-franciszka', 'piotr-kucharski-wielogora', 'niepewne', 'Józef Kucharski z Wielogóry, syn Piotra i Petronelli (42/1839, 12/1862), jest ojcem Franciszka ur. 1869 (3/1869). Że to ojciec naszego Franciszka zm. 1936 – tylko kandydat (porcja 94, pytanie 71).'),
  ('jozef-kucharski-ojciec-franciszka', 'petronella-kucharska-strozek', 'niepewne', 'Jak wyżej: matka Józefa z Wielogóry według aktów 42/1839 i 12/1862.');

insert into malzenstwo (a, b, data, rok, miejsce, pewnosc, uwagi) values
  ('kajetan-kucharski-wielogora', 'klara-kucharska-wojcik', null, 1793, 'wsola', 'prawdopodobne', 'Tylko indeks Geneteki (Wsola 1793, bez numeru aktu). Księgi parafialne sprzed 1810 nie są w Szukajwarchiwach.'),
  ('piotr-kucharski-wielogora', 'petronella-kucharska-strozek', '1826-01-31', 1826, 'wsola', 'pewne', 'Akt 9/1826, Wsola, skan odczytany.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('skan:wsola:1826:S:9', 'akt ślubu',
   'Akt ślubu Piotra Kucharskiego i Petronelli Struszczanki, Wsola 9/1826 (Wielogóra)', 1826, '9', 'Wsola', 'Wielogóra', 'polski',
   '{"spisano":"31 stycznia 1826, godz. 10 rano, Wsola","pan_mlody":"Piotr Kucharski, kawaler, młodzian, rolnik w Wielogórze, urodzony w Wielogórze z Kajetana i Klary małżonków Kucharskich tamże zamieszkałych, lat 20","panna_mloda":"Petronella Struszczanka, panna, córka Macieja i Jadwigi małżonków Struszków (?) w Wielogórze zamieszkałych, lat 18, urodzona w Wielogórze, przy rodzicach","swiadkowie":"Józef Jaworski, leśniczy z Wielogóry, lat 65 (?), i Gabriel Karasiński, włościanin i gospodarz z Wielogóry, lat 73","zapowiedzi":"15, 22 i 29 stycznia 1826 w parafii Wsola","zgoda":"ustne zezwolenie rodziców obecnych przy akcie","ksiadz":"ks. Tadeusz Gacki, proboszcz wsolski, urzędnik stanu cywilnego"}',
   'Działo się we Wsoli 31 stycznia 1826 r. o 10 rano. W obecności świadków Józefa Jaworskiego, leśniczego ze wsi Wielogóra, lat 65 (?), i Gabriela Karasińskiego, włościanina i gospodarza z Wielogóry, lat 73, zawarto religijne małżeństwo między Piotrem Kucharskim, młodzianem, rolnikiem w Wielogórze zamieszkałym, urodzonym w Wielogórze z Kajetana i Klary małżonków Kucharskich tamże zamieszkałych, lat 20, a panną Petronellą Struszczanką, córką Macieja i Jadwigi małżonków Struszków w Wielogórze zamieszkałych, lat 18, tamże urodzoną i przy rodzicach zostającą. Były trzy zapowiedzi (15, 22 i 29 stycznia) w parafii wsolskiej; rodzice obecni wyrazili zgodę ustnie. Umowy przedślubnej nie zawarto. Stawający pisać nie umieją. Ks. Tadeusz Gacki, proboszcz wsolski.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2932775', '{/skany/wsola_1826_S_9.jpg}', '2026-12-31 09:56+01', 'browser',
   'AP Radom 58/174/0/1/4 (duplikat Wsola 1825–1834), skan 74 z 324, prawa strona (s. 53), u góry. Śluby 1826 to skany 72–77. Indeks Geneteki: Piotr (Kajetan, Klara) × Petronella Struszcz (Maciej, Jadwiga).'),
  ('skan:wsola:1839:U:42', 'akt urodzenia',
   'Akt urodzenia Józefa Kucharskiego, Wsola 42/1839 (Wielogóra) – syn Piotra i Petronelli ze Stróżków', 1839, '42', 'Wsola', 'Wielogóra', 'polski',
   '{"spisano":"11 sierpnia 1839 (?), godz. 9 rano, Wsola","ojciec":"Piotr Kucharski, w Wielogórze zamieszkały, lat 34","matka":"Petronella ze Stróżków, lat 28 (?)","urodzony":"onegdaj (ok. 9 sierpnia 1839), godz. 12 w południe, Wielogóra","swiadkowie":"Benedykt Sałaciński, lat 50 (?), i Wawrzyniec Szczepański, lat 50 (?), obydwaj w Wielogórze zamieszkali","chrzestni":"Benedykt Sałaciński i Maryanna Nowakowska","urzednik":"ks. Teofil Jakubowski, urzędnik stanu cywilnego"}',
   'Działo się we Wsoli 11 (?) sierpnia 1839 r. o 9 rano. Stawił się Piotr Kucharski, w Wielogórze zamieszkały, lat 34, w obecności Benedykta Sałacińskiego i Wawrzyńca Szczepańskiego, obydwóch w Wielogórze zamieszkałych, i okazał dziecię płci męskiej, urodzone onegdaj o godzinie dwunastej w południe z jego małżonki Petronelli ze Stróżków. Na chrzcie nadano mu imię Józef; chrzestnymi byli Benedykt Sałaciński i Maryanna Nowakowska. Stawający i świadkowie pisać nie umieją. Ks. Teofil Jakubowski.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2932780', '{/skany/wsola_1839_U_42.jpg}', '2026-12-31 09:58+01', 'browser',
   'AP Radom 58/174/0/1/9 (duplikat Wsola 1839), skan 8 z 33, prawa strona, środek. Skorowidz urodzeń 1839 (skan 14): „42 – Kucharski Józef – karta 11”. Dzień spisania i wiek matki odczytane niepewnie. Świadek Wawrzyniec Szczepański to zapewne szwagier Piotra (mąż Anny Kucharskiej, ślub Wsola 1/1811).'),
  ('skan:wsola:1862:S:12', 'akt ślubu',
   'Akt ślubu Józefa Kucharskiego i Katarzyny Majewskiej, Wsola 12/1862 (Wielogóra)', 1862, '12', 'Wsola', 'Wielogóra', 'polski',
   '{"spisano":"26 listopada 1862, godz. 9 rano, Wsola","pan_mlody":"Józef Kucharski, młodzian, urodzony w Wielogórze z niegdy Piotra i Petronelli ze Stróżków małżonków Kucharskich, włościan, tamże na służbie zamieszkały, lat 23","panna_mloda":"Katarzyna Majewska, panna, urodzona w Wielogórze z Józefa i Katarzyny z Przychodniów małżonków Majewskich, włościan, tamże przy rodzicach zamieszkała, lat 21","swiadkowie":"Jakub Sałaciński (?), lat 40, i Antoni Kucharski, lat 40, gospodarze rolni w Wielogórze","zapowiedzi":"9, 16 i 23 listopada 1862 w parafii Wsola","ksiadz":"ks. Franciszek Brzozowski"}',
   'Działo się we wsi Wsola 26 listopada 1862 r. o 9 rano. W obecności świadków Jakuba Sałacińskiego (?), lat 40, i Antoniego Kucharskiego, lat 40, obydwóch gospodarzy rolnych w Wielogórze, zawarto religijne małżeństwo między Józefem Kucharskim, młodzianem urodzonym w Wielogórze z niegdy Piotra i Petronelli ze Stróżków małżonków Kucharskich, włościan, tamże na służbie zamieszkałym, lat 23, a Katarzyną Majewską, panną urodzoną w Wielogórze z Józefa i Katarzyny z Przychodniów małżonków Majewskich, włościan, tamże przy rodzicach zamieszkałą, lat 21. Były trzy zapowiedzi (9, 16 i 23 listopada) w parafii Wsola; tamowania nie było. Umowy przedślubnej nie zawarto. Nowożeńcy i świadkowie pisać nie umieją. Ks. Franciszek Brzozowski.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2932803', '{/skany/wsola_1862_S_12.jpg}', '2026-12-30 23:12+01', 'browser',
   'AP Radom 58/174/0/1/32 (duplikat Wsola 1862), skan 22 z 37, prawa strona, dół. Indeks Geneteki: Józef (Piotr, Petronella Stróżka) × Katarzyna Majewska (Józef, Katarzyna Przychodzień). Świadek Antoni Kucharski (40 l.) to zapewne ten sam Antoni z Wielogóry, żonaty z Józefą z Sałatów (99/1866) – może stryj albo starszy brat Józefa.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('skan:wsola:1826:S:9', 'piotr-kucharski-wielogora', 'pan młody', 'pewne', 'Imię, nazwisko, Wielogóra, rodzice Kajetan i Klara.'),
  ('skan:wsola:1826:S:9', 'petronella-kucharska-strozek', 'panna młoda', 'pewne', 'Petronella Struszczanka, córka Macieja i Jadwigi, 18 l.'),
  ('skan:wsola:1826:S:9', 'kajetan-kucharski-wielogora', 'ojciec pana młodego', 'pewne', 'Żyjący w 1826 r. w Wielogórze.'),
  ('skan:wsola:1826:S:9', 'klara-kucharska-wojcik', 'matka pana młodego', 'prawdopodobne', 'W akcie tylko „Klara”; nazwisko z indeksów Geneteki.'),
  ('skan:wsola:1839:U:42', 'piotr-kucharski-wielogora', 'ojciec', 'pewne', 'Piotr Kucharski z Wielogóry, 34 l.; żona Petronella ze Stróżków.'),
  ('skan:wsola:1839:U:42', 'petronella-kucharska-strozek', 'matka', 'pewne', 'Petronella ze Stróżków.'),
  ('skan:wsola:1839:U:42', 'jozef-kucharski-ojciec-franciszka', 'kandydat – urodzony', 'niepewne', 'Józef z Wielogóry, ur. 9.08.1839 – ojciec Franciszka 3/1869; że to Józef z aktu zgonu 584/1936 – kandydat (porcja 94).'),
  ('skan:wsola:1862:S:12', 'piotr-kucharski-wielogora', 'ojciec pana młodego (zmarły)', 'pewne', '„z niegdy Piotra i Petronelli ze Stróżków” – Piotr nie żył w 1862 r.'),
  ('skan:wsola:1862:S:12', 'petronella-kucharska-strozek', 'matka pana młodego (zmarła?)', 'pewne', 'Petronella ze Stróżków.'),
  ('skan:wsola:1862:S:12', 'jozef-kucharski-ojciec-franciszka', 'kandydat – pan młody', 'niepewne', 'Józef × Katarzyna Majewska – rodzice Franciszka 3/1869 i Maryanny 74/1866; że to nasz Józef – kandydat (porcja 94).')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 95: kandydat (Józef z Wielogóry) to syn Piotra Kucharskiego i Petronelli ze Stróżków, ur. 9.08.1839 w Wielogórze (Wsola 42/1839), ślub 26.11.1862 w Wsoli z Katarzyną Majewską, córką Józefa i Katarzyny z Przychodniów (12/1862). Dziadkowie: Kajetan Kucharski i Klara Wójcik (ślub Wsola 1793).'
where id = 'jozef-kucharski-ojciec-franciszka';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 95: ślub Józefa z Katarzyną Majewską znaleziony – Wsola 12/1862 (26.11.1862); Józef ur. 9.08.1839 w Wielogórze (42/1839), syn Piotra i Petronelli ze Stróżków. Wciąż otwarte: kim była Magdalena z Bocheńskich (zgon Katarzyny i drugi ślub Józefa w Wsoli 1869–1877).'
where id = 71;

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (72, 'piotr-kucharski-wielogora', 'Kiedy zmarli Piotr Kucharski i Petronella ze Stróżków z Wielogóry i czy Antoni Kucharski (ok. 1822) to ich syn?',
   'Zgonów Wsoli nie ma w Genetece. Przejrzeć skorowidze zgonów w duplikatach Wsoli 1839–1862 (jednostki 2932780–2932803), litera K. Antoni Kucharski, 40 l. w 1862 r., świadek ślubu Józefa – szukać jego urodzenia ok. 1821–1822 (duplikat 1810–1822, jedn. 2932772) i ślubu z Józefą Sałat. Z tego samego duplikatu 1810–1822: ślub Anny Kucharskiej 1/1811 (rodzice Kajetan i Klara Wójcik) i urodzenie Piotra ok. 1805 (sprzed 1810 – księgi parafialne, nie w Szukajwarchiwach).', 2, 'otwarte');
