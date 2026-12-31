-- Porcja 124 (31.12.2026): Nowotarscy – ślub Tadeusza w Radomiu (1939), rodzice z Jarosławia (1904), dziadkowie z Rozdołu i Chodorowa (1855–1857);
-- Stanisława Kusz z Kusz (Krzeszów 1913). Źródła: Geneteka (pojedyncze wyszukiwania), Metryki PTG (skan oglądany, nie zapisany),
-- AGAD metrykalia lwowskie (skan oglądany), Lubgens (skan oglądany). Skanów nie kopiujemy do repozytorium.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, kraj, parafia, uwagi) values
  ('laszki', 'Laszki', 'wieś', 'Laszki', 'jarosławski', 'podkarpackie', 'Polska', 'Laszki',
   'Wieś na wschód od Jarosławia. Tu urodził się Tadeusz Nowotarski (1913) i mieszkał jego brat Jan (1932: „z Laszki Długie(?), par. Laszki”).'),
  ('jaroslaw', 'Jarosław', 'miasto', 'Jarosław', 'jarosławski', 'podkarpackie', 'Polska', 'Jarosław – kolegiata',
   'Ślub Kazimierza Nowotarskiego z Heleną Wroną (1904), przedmieście Głębockie.'),
  ('kusze', 'Kusze', 'wieś', 'Harasiuki', 'niżański', 'podkarpackie', 'Polska', 'Krzeszów',
   'Wieś w dawnej parafii Krzeszów (pow. biłgorajski, gub. lubelska). Tu urodziła się Stanisława Kusz (1913).'),
  ('rozdol', 'Rozdół', 'miasteczko', null, 'mikołajowski', 'obw. lwowski', 'Ukraina', 'Rozdół',
   'Dobra Rozdół (Lanckorońscy). W 1857 r. Ludwik Nowotarski był tu kasjerem dominium („praefectus cassae dominicalis”).'),
  ('chodorow', 'Chodorów', 'miasto', null, 'stryjski', 'obw. lwowski', 'Ukraina', 'Chodorów',
   'Ślub Ludwika Nowotarskiego z Apolonią Dembińską (1855) i chrzty trojga ich dzieci (1855–1861).');

update osoba set imie = 'Tadeusz Marian', ur_miejsce = 'laszki', ur_miejsce_pewne = false, pewnosc = 'pewne',
  uwagi = uwagi || ' Porcja 124: akt ślubu Radom św. Jan 259/1939 – „Tadeusz-Marian Nowotarski, syn zmarłego Kazimierza i Heleny z Wronów, kawaler, szofer, urodzony w Laszkach(?) parafii Jarosław 12 listopada 1913”, zamieszkały w Radomiu, Plac Jagielloński 5. Data urodzenia zgadza się co do dnia z danymi rodziny.'
where id = 'tadeusz-nowotarski-1913';

update osoba set nazwisko_rodowe = 'Kusz', ur_data = '1913-08-23', ur_miejsce = 'kusze', ur_miejsce_pewne = true, pewnosc = 'pewne',
  uwagi = uwagi || ' Porcja 124: z domu Kusz. Akt urodzenia Krzeszów 147/1913: urodzona w Kuszach 10/23 VIII 1913, ochrzczona i zapisana 11/24 VIII (stąd 24.08 w pamięci rodziny), córka niezamężnej Rozalii Kusz, 22 l. Akt ślubu 1939: ur. 23 VIII 1913 w Kuszach, par. Krzeszów, pow. Biłgoraj, przynależna do gminy Huta Krzeszowska.'
where id = 'stanislawa-nowotarska-1913';

update malzenstwo set data = '1939-12-26', rok = 1939, miejsce = 'radom', pewnosc = 'pewne',
  uwagi = 'Radom, parafia św. Jana, akt 259/1939. Świadkowie: Łukasz Kusz(?), kupiec, i Adam Nowotarski, geometra (zapewne krewny Tadeusza).'
where a = 'tadeusz-nowotarski-1913' and b = 'stanislawa-nowotarska-1913';

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne,
                   zg_data, zg_rok, zg_okolo, zg_miejsce, zyje, rod, pewnosc, uwagi) values
  ('kazimierz-nowotarski', 'Kazimierz Wiktor', 'Nowotarski', null, 'M', null, null, false, null, false,
   null, null, false, null, false, '{nowotarski}', 'pewne',
   'Ojciec Tadeusza. Syn Ludwika i Apolonii z Dębińskich. Ożenił się 1904 r. w Jarosławiu (kolegiata, przedmieście Głębockie) jako wdowiec po Franciszce Wisłockiej. Rodzina mieszkała potem w Laszkach. Zmarł przed 26.12.1939 („zmarłego Kazimierza” w akcie ślubu syna). Miejsca i daty urodzenia nie znamy (nie ma go wśród zindeksowanych chrztów rodzeństwa w Chodorowie i Rozdole 1855–1861 – zapewne młodszy).'),
  ('helena-nowotarska-wrona', 'Helena Michalina', 'Nowotarska', 'Wrona', 'K', null, null, false, null, false,
   null, null, false, null, false, '{nowotarski}', 'pewne',
   'Matka Tadeusza. Córka Franciszka Wrony i Marii z Brzozowskich. Ślub z Kazimierzem 1904 w Jarosławiu. W 1939 r. żyła.'),
  ('jan-nowotarski-1907', 'Jan', 'Nowotarski', null, 'M', null, 1907, true, null, false,
   null, null, false, null, false, '{nowotarski}', 'prawdopodobne',
   'Brat Tadeusza. 20.11.1932 w Wieliczce (Koźmice Wielkie) poślubił Adolfinę Stachurę (29 l.); sam „kawaler z Laszki Długie(?) par. Laszki, l. 25” – ur. ok. 1907.'),
  ('franciszek-wrona', 'Franciszek', 'Wrona', null, 'M', null, null, false, null, false,
   null, null, false, null, false, '{nowotarski}', 'prawdopodobne', 'Ojciec Heleny Nowotarskiej (wg indeksu ślubu Jarosław 1904).'),
  ('maria-wrona-brzozowska', 'Maria', 'Wrona', 'Brzozowska', 'K', null, null, false, null, false,
   null, null, false, null, false, '{nowotarski}', 'prawdopodobne', 'Matka Heleny Nowotarskiej (wg indeksu ślubu Jarosław 1904).'),
  ('ludwik-nowotarski', 'Ludwik', 'Nowotarski', null, 'M', null, null, false, null, false,
   null, null, false, null, false, '{nowotarski}', 'prawdopodobne',
   'Dziadek Tadeusza. 1855 ślub w Chodorowie z Apolonią Dembińską. W 1857 r. w Rozdole „Praefectus Cassae dominicalis” – kasjer (prefekt kasy) dominium Rozdół. Dzieci: Stanisław Jan (Chodorów 1855), Michał Ludwik (Rozdół 25.03.1857), Aleksander Franciszek (Chodorów 1860), Maria Jadwiga Józefa (Chodorów 1861), Kazimierz Wiktor. Rodzice niepewni: chrzest 1857 – Michał i Marianna Sozańska(?), indeks ślubu 1855 – Józef i Maria Gabryelowicz.'),
  ('apolonia-nowotarska-debinska', 'Apolonia', 'Nowotarska', 'Dębińska', 'K', null, null, false, null, false,
   null, null, false, null, false, '{nowotarski}', 'prawdopodobne',
   'Babka Tadeusza. W indeksach także „Dembińska”, „Rawicz Dembińska”, „Apolonia Franciszka” – herb Rawicz. Córka Franciszka Dębińskiego i Marianny (Marii) z Dramińskich.'),
  ('franciszek-debinski', 'Franciszek', 'Dębiński', null, 'M', null, null, false, null, false,
   null, null, false, null, false, '{nowotarski}', 'prawdopodobne', 'Ojciec Apolonii Nowotarskiej (chrzest Rozdół 1857, indeks ślubu Chodorów 1855 – oba źródła zgodne). Rawicz Dembiński?'),
  ('marianna-debinska-draminska', 'Marianna', 'Dębińska', 'Dramińska', 'K', null, null, false, null, false,
   null, null, false, null, false, '{nowotarski}', 'prawdopodobne', 'Matka Apolonii Nowotarskiej. W indeksie ślubu 1855 „Maria Dramińska”, w chrzcie 1857 „Marianna Dramińska(?)”.'),
  ('rozalia-kusz', 'Rozalia', 'Kusz', null, 'K', null, 1891, true, 'kusze', false,
   null, null, false, null, false, '{nowotarski}', 'pewne', 'Matka Stanisławy Nowotarskiej. Niezamężna włościanka z Kusz, w 1913 r. 22 l. (ur. ok. 1891).');

insert into malzenstwo (a, b, data, rok, miejsce, kolejnosc_b, pewnosc, uwagi) values
  ('kazimierz-nowotarski', 'helena-nowotarska-wrona', null, 1904, 'jaroslaw', null, 'prawdopodobne', 'Jarosław – kolegiata, akt 1/1904 (indeks Geneteki). Kazimierz – wdowiec po Franciszce Wisłockiej.'),
  ('franciszek-wrona', 'maria-wrona-brzozowska', null, null, null, null, 'prawdopodobne', null),
  ('ludwik-nowotarski', 'apolonia-nowotarska-debinska', null, 1855, 'chodorow', null, 'prawdopodobne', 'Chodorów 1855 (indeks Geneteki, CPAHU Lwów).'),
  ('franciszek-debinski', 'marianna-debinska-draminska', null, null, null, null, 'prawdopodobne', null);

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('tadeusz-nowotarski-1913', 'kazimierz-nowotarski', 'pewne', 'Akt ślubu Radom św. Jan 259/1939: syn zmarłego Kazimierza i Heleny z Wronów; data urodzenia 12.11.1913 jak u rodziny.'),
  ('tadeusz-nowotarski-1913', 'helena-nowotarska-wrona', 'pewne', 'Akt ślubu Radom św. Jan 259/1939.'),
  ('jan-nowotarski-1907', 'kazimierz-nowotarski', 'prawdopodobne', 'Indeks ślubu Wieliczka 4/1932: rodzice Kazimierz i Helena Wrona, z par. Laszki.'),
  ('jan-nowotarski-1907', 'helena-nowotarska-wrona', 'prawdopodobne', 'Indeks ślubu Wieliczka 4/1932.'),
  ('helena-nowotarska-wrona', 'franciszek-wrona', 'prawdopodobne', 'Indeks ślubu Jarosław 1/1904.'),
  ('helena-nowotarska-wrona', 'maria-wrona-brzozowska', 'prawdopodobne', 'Indeks ślubu Jarosław 1/1904.'),
  ('kazimierz-nowotarski', 'ludwik-nowotarski', 'prawdopodobne', 'Indeks ślubu Jarosław 1/1904: Kazimierz Wiktor, syn Ludwika i Apolonii Dębińskiej. Ta sama para ma dzieci w Chodorowie i Rozdole 1855–1861.'),
  ('kazimierz-nowotarski', 'apolonia-nowotarska-debinska', 'prawdopodobne', 'Indeks ślubu Jarosław 1/1904.'),
  ('apolonia-nowotarska-debinska', 'franciszek-debinski', 'prawdopodobne', 'Chrzest Rozdół 1857 (skan) i indeks ślubu Chodorów 1855 – zgodne.'),
  ('apolonia-nowotarska-debinska', 'marianna-debinska-draminska', 'prawdopodobne', 'Chrzest Rozdół 1857 (skan) i indeks ślubu Chodorów 1855 – zgodne.'),
  ('stanislawa-nowotarska-1913', 'rozalia-kusz', 'pewne', 'Akt urodzenia Krzeszów 147/1913 i akt ślubu Radom 259/1939 („córka niezamężnej Rozalii Kusz”).');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:radom-jan:1939:M:259', 'akt ślubu', 'Akt ślubu Tadeusza Mariana Nowotarskiego i Stanisławy Kusz, Radom św. Jan 259/1939', 1939, '259', 'Radom św. Jan', 'Radom', 'polski',
   '{"data":"26.12.1939, godz. 9, kancelaria parafii św. Jana w Radomiu","swiadkowie":"Łukasz Kusz(?), kupiec, i Adam Nowotarski, geometra, obaj pełnoletni z Radomia","pan_mlody":"Tadeusz-Marian Nowotarski, syn zmarłego Kazimierza i Heleny z Wronów, kawaler, szofer, ur. w Laszkach(?) parafii Jarosław 12.11.1913, zam. Radom, Plac Jagielloński 5, przynależny do Magistratu w Radomiu","panna_mloda":"Stanisława Kusz, córka niezamężnej Rozalii Kusz, panna przy rodzinie, ur. we wsi Kusze, par. Krzeszów, pow. Biłgoraj, 23.08.1913, zam. Radom, Plac Jagielloński 5, przynależna do gminy Huta Krzeszowska","zapowiedzi":"10, 17 i 24 grudnia 1939","slubu_udzielil":"ks. Bolesław Fochtman(?), wikariusz","margines":"Radom. Tadeusz-Marian Nowotarski k. ur. 12.XI.1913 r. z Stanisławą Kusz p. ur. 23.VIII.1913 r."}',
   'Działo się w Kancelarii Parafialnej Świętego Jana w Radomiu 26 grudnia 1939 r. o godz. 9. W obecności świadków Łukasza Kusza (?), kupca, i Adama Nowotarskiego, geometry, obu pełnoletnich z Radomia, zawarto religijny związek małżeński między Tadeuszem-Marianem Nowotarskim, synem zmarłego Kazimierza i Heleny z Wronów, kawalerem, szoferem, urodzonym w Laszkach (?) parafii Jarosław 12 listopada 1913, zamieszkałym w Radomiu przy Placu Jagiellońskim 5, a Stanisławą Kusz, córką niezamężnej Rozalii Kusz, panną przy rodzinie, urodzoną we wsi Kusze parafii Krzeszów, powiatu biłgorajskiego, 23 sierpnia 1913, zamieszkałą tamże. Trzy zapowiedzi: 10, 17 i 24 grudnia. Ślubu udzielił ks. Bolesław Fochtman (?), wikariusz.',
   'https://metryki.genealodzy.pl/id2111-sy1939-kt1', '2026-12-31 16:41+01', 'browser',
   'Znaleziony przez Geneteka (S, mazowieckie, Nowotarski 1880–1960). Skan (AP Radom, zesp. 156, M-1939, plik 258-259, prawa strona) tylko oglądany w Metrykach PTG – nie zapisany. Nazwa miejsca urodzenia pana młodego czytana niepewnie; ślub brata Jana (1932) wskazuje na Laszki.'),
  ('geneteka:jaroslaw-kolegiata:1904:S:1', 'indeks: akt ślubu', 'Geneteka: ślub Kazimierza Wiktora Nowotarskiego i Heleny Michaliny Wrony, Jarosław – kolegiata 1/1904', 1904, '1', 'Jarosław – kolegiata', 'Jarosław', 'polski',
   '{"pan_mlody":"Kazimierz Wiktor Nowotarski, syn Ludwika i Apolonii Dębińskiej, wdowiec po Franciszce Wisłockiej","panna_mloda":"Helena Michalina Wrona, córka Franciszka i Marii Brzozowskiej","miejscowosc":"Głembockie przedmieście","ksiegi":"Archiwum Państwowe w Przemyślu"}', null,
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=S&w=09pk&rid=S&search_lastname=Nowotarski&search_lastname2=Wrona', '2026-12-31 16:48+01', 'browser',
   'Sam indeks, skanu nie widzieliśmy. Para Kazimierz × Helena Wrona i Jarosław zgadzają się z aktem ślubu Tadeusza (1939).'),
  ('geneteka:wieliczka:1932:S:4', 'indeks: akt ślubu', 'Geneteka: ślub Jana Nowotarskiego i Adolfiny Stachury, Wieliczka 4/1932', 1932, '4', 'Wieliczka', 'Koźmice Wielkie', 'polski',
   '{"data":"20.11.1932","pan_mlody":"Jan Nowotarski, syn Kazimierza i Heleny Wrony, kawaler z Laszki Długie(?) par. Laszki, 25 l.","panna_mloda":"Adolfina Stachura, córka Jakuba i Magdaleny Pieczonki, 29 l.","ksiegi":"Archiwum Narodowe w Krakowie","skan":"skanoteka.genealodzy.pl id1894-sy4535-kt5"}', null,
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=S&w=06mp&rid=S&search_lastname=Nowotarski&search_lastname2=Wrona', '2026-12-31 16:58+01', 'browser',
   'Sam indeks. Brat Tadeusza; wskazuje, że rodzina mieszkała w Laszkach (pow. jarosławski).'),
  ('skan:agad-301-1169:rozdol:1857:michal-ludwik', 'akt chrztu', 'Chrzest Michała Ludwika Nowotarskiego, Rozdół 1857 (AGAD, zesp. 301, sygn. 1169, s. 191)', 1857, null, 'Rozdół', 'Rozdół', 'łaciński',
   '{"dziecko":"Michael Ludovicus (binominis), ur. 25.03.1857 (data z indeksu)","ojciec":"Ludovicus Nowotarski, filius Michaelis et Mariannae Sozańska(?); conditio: Praefectus Cassae dominicalis","matka":"Appolonia Dębińska, filia Francisci et Mariannae Dramińska(?)","chrzestni":"Joannes Stecieck(?), Comissarius bonorum Rozdół, i Aloysia Zajączkowska, vidua","chrzcil":"ks. Franciszek Sołtysiak(?)"}',
   'Michał Ludwik (dwojga imion), syn prawowity Ludwika Nowotarskiego, syna Michała i Marianny z Sozańskich (?), prefekta kasy dominialnej, i Apolonii z Dębińskich, córki Franciszka i Marianny z Dramińskich (?). Chrzestni: Jan Stecieck (?), komisarz dóbr Rozdół, i Alojza Zajączkowska, wdowa.',
   'http://agadd.home.net.pl/metrykalia/301/sygn.%201169/pages/PL_1_301_1169_0097.htm', '2026-12-31 16:55+01', 'browser',
   'Znaleziony przez Geneteka (B, Ukraina, Nowotarski 1840–1885). Skan AGAD tylko oglądany. Rodzice Ludwika podani tu inaczej niż w indeksie ślubu 1855 (Józef i Maria Gabryelowicz) – do wyjaśnienia na skanie ślubu.'),
  ('geneteka:chodorow:nowotarski-debinska:1855-1861', 'indeks: akty urodzeń i ślubów', 'Geneteka: Ludwik Nowotarski i Apolonia Dembińska – ślub 1855 i chrzty dzieci, Chodorów i Rozdół 1855–1861', 1861, null, 'Chodorów', 'Chodorów', 'polski',
   '{"slub":"1855 Chodorów: Ludwik Nowotarski (Józef, Maria Gabryelowicz) × Apolonia Dembińska (Franciszek, Maria Dramińska)","dzieci":["Stanisław Jan, Chodorów 1855","Michał Ludwik, Rozdół 25.03.1857","Aleksander Franciszek, Chodorów 1860 (śluby: 1884 Lwów św. Andrzej z Józefą Sikorską; 26.11.1886 Podhajczyki, par. Wyżniany, z Amalią Marianną Muhln)","Maria Jadwiga Józefa, Chodorów 1861 (matka „Rawicz Dembińska”)"],"ksiegi":"CPAHU we Lwowie (skany FamilySearch), AGAD"}', null,
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=S&w=21uk&rid=S&search_lastname=Nowotarski&from_date=1780&to_date=1905', '2026-12-31 17:08+01', 'browser',
   'Same indeksy (skany na FamilySearch – nie oglądane). Kazimierza Wiktora wśród nich nie ma.'),
  ('skan:krzeszow:1913:U:147', 'akt urodzenia', 'Akt urodzenia Stanisławy Kusz, Krzeszów 147/1913', 1913, '147', 'Krzeszów', 'Kusze', 'rosyjski',
   '{"spisano":"11/24.08.1913, godz. 14, posad Krzeszów","zglaszajaca":"Marianna Łoś(?), akuszerka, 40+ l., z Kusz","swiadkowie":"Józef Krupa(?), 47 l., i Antoni Łokaj, 28 l., rolnicy z Kusz","urodzona":"w Kuszach 10/23.08.1913 o 4 rano","matka":"niezamężna włościanka Rozalia Kusz, 22 l.","imie":"Stanisława","chrzestni":"Józef Kruk(?) i Katarzyna Wołoszyn"}',
   'Działo się w posadzie Krzeszów 11/24 sierpnia 1913 r. o 2 po południu. Stawiła się Marianna Łoś (?), akuszerka z Kusz, w obecności Józefa Krupy (?), 47 l., i Antoniego Łokaja, 28 l., rolników z Kusz, i okazała dziecię płci żeńskiej urodzone w Kuszach wczoraj o 4 rano z niezamężnej włościanki Rozalii Kusz, lat 22. Dziecięciu nadano imię Stanisława; chrzestnymi byli Józef Kruk (?) i Katarzyna Wołoszyn.',
   'https://fotolubgens.lubgens.eu/krzeszow/Krzeszow/urodzenia/ur_1911-1915/krze_4147.JPG', '2026-12-31 17:03+01', 'browser',
   'Znaleziony przez Geneteka (B, podkarpackie, Kusz Stanisława 1910–1916). Zdjęcie Lubgens (archiwum parafialne) tylko oglądane. Data i miejsce zgadzają się z aktem ślubu 1939.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz from dokument d join (values
  ('skan:radom-jan:1939:M:259', 'tadeusz-nowotarski-1913', 'pan młody', 'pewne', 'Ur. 12.11.1913 – zgodnie z rodziną; żona Stanisława.'),
  ('skan:radom-jan:1939:M:259', 'stanislawa-nowotarska-1913', 'panna młoda', 'pewne', 'Stanisława Kusz, ur. 23.08.1913.'),
  ('skan:radom-jan:1939:M:259', 'kazimierz-nowotarski', 'ojciec', 'pewne', '„syn zmarłego Kazimierza”.'),
  ('skan:radom-jan:1939:M:259', 'helena-nowotarska-wrona', 'matka', 'pewne', '„i Heleny z Wronów”.'),
  ('skan:radom-jan:1939:M:259', 'rozalia-kusz', 'matka', 'pewne', '„córka niezamężnej Rozalii Kusz”.'),
  ('geneteka:jaroslaw-kolegiata:1904:S:1', 'kazimierz-nowotarski', 'pan młody', 'prawdopodobne', 'Kazimierz Wiktor, wdowiec.'),
  ('geneteka:jaroslaw-kolegiata:1904:S:1', 'helena-nowotarska-wrona', 'panna młoda', 'prawdopodobne', 'Helena Michalina Wrona.'),
  ('geneteka:jaroslaw-kolegiata:1904:S:1', 'ludwik-nowotarski', 'ojciec', 'prawdopodobne', 'Ojciec pana młodego.'),
  ('geneteka:jaroslaw-kolegiata:1904:S:1', 'apolonia-nowotarska-debinska', 'matka', 'prawdopodobne', 'Matka pana młodego.'),
  ('geneteka:jaroslaw-kolegiata:1904:S:1', 'franciszek-wrona', 'ojciec', 'prawdopodobne', 'Ojciec panny młodej.'),
  ('geneteka:jaroslaw-kolegiata:1904:S:1', 'maria-wrona-brzozowska', 'matka', 'prawdopodobne', 'Matka panny młodej.'),
  ('geneteka:wieliczka:1932:S:4', 'jan-nowotarski-1907', 'pan młody', 'prawdopodobne', 'Syn Kazimierza i Heleny Wrony, z par. Laszki, 25 l.'),
  ('geneteka:wieliczka:1932:S:4', 'kazimierz-nowotarski', 'ojciec', 'prawdopodobne', 'Ojciec pana młodego.'),
  ('geneteka:wieliczka:1932:S:4', 'helena-nowotarska-wrona', 'matka', 'prawdopodobne', 'Matka pana młodego.'),
  ('skan:agad-301-1169:rozdol:1857:michal-ludwik', 'ludwik-nowotarski', 'ojciec', 'prawdopodobne', 'Prefekt kasy dominialnej w Rozdole.'),
  ('skan:agad-301-1169:rozdol:1857:michal-ludwik', 'apolonia-nowotarska-debinska', 'matka', 'prawdopodobne', 'Matka dziecka.'),
  ('skan:agad-301-1169:rozdol:1857:michal-ludwik', 'franciszek-debinski', 'dziadek', 'prawdopodobne', 'Ojciec matki dziecka.'),
  ('skan:agad-301-1169:rozdol:1857:michal-ludwik', 'marianna-debinska-draminska', 'babka', 'prawdopodobne', 'Matka matki dziecka.'),
  ('geneteka:chodorow:nowotarski-debinska:1855-1861', 'ludwik-nowotarski', 'pan młody', 'prawdopodobne', 'Ślub 1855 i ojciec czworga dzieci.'),
  ('geneteka:chodorow:nowotarski-debinska:1855-1861', 'apolonia-nowotarska-debinska', 'panna młoda', 'prawdopodobne', 'Ślub 1855.'),
  ('geneteka:chodorow:nowotarski-debinska:1855-1861', 'kazimierz-nowotarski', 'brak wpisu', 'niepewne', 'Wśród zindeksowanych dzieci 1855–1861 nie ma Kazimierza.'),
  ('skan:krzeszow:1913:U:147', 'stanislawa-nowotarska-1913', 'dziecko', 'pewne', 'Ur. 23.08.1913 w Kuszach.'),
  ('skan:krzeszow:1913:U:147', 'rozalia-kusz', 'matka', 'pewne', 'Niezamężna, 22 l.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update pytanie set status = 'rozwiazane',
  wynik = 'Porcja 124: ur. 12.11.1913 w Laszkach(?), par. Jarosław; syn Kazimierza Wiktora Nowotarskiego i Heleny Michaliny z Wronów (ślub Jarosław 1904); dziadkowie Ludwik Nowotarski (kasjer dóbr Rozdół 1857) i Apolonia Rawicz-Dębińska (ślub Chodorów 1855).'
where id = 87;

update pytanie set status = 'rozwiazane',
  wynik = 'Porcja 124: z domu Kusz – córka niezamężnej Rozalii Kusz, ur. 23.08.1913 w Kuszach, par. Krzeszów (akt 147/1913); ślub Radom św. Jan 259/1939.'
where id = 88;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 124: Geneteka B mazowieckie Molik Marianna 1924–1928 – brak; S Cieślik Stanisław × Marianna 1940–1950 – brak (Wrzos/Przytyk z tych lat zapewne niezindeksowane).'
where id = 89;

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
(90, 'kazimierz-nowotarski',
 'Gdzie i kiedy urodził się Kazimierz Wiktor Nowotarski i kiedy zmarł (przed 1939)? Kim była jego pierwsza żona Franciszka Wisłocka i czy Adam Nowotarski, geometra w Radomiu (1939), to jego syn?',
 'Chrzty w parafiach Chodorów, Rozdół, Lwów po 1861 (CPAHU, AGAD 301); akt ślubu Jarosław 1/1904 (AP Przemyśl) – wiek i miejsce urodzenia pana młodego; księgi zgonów Laszki i Jarosław 1904–1939.',
 1, 'otwarte'),
(91, 'ludwik-nowotarski',
 'Kim byli rodzice Ludwika Nowotarskiego: Michał i Marianna Sozańska (chrzest syna, Rozdół 1857) czy Józef i Maria Gabryelowicz (indeks ślubu, Chodorów 1855)? Skąd pochodził i kiedy zmarł?',
 'Skan ślubu Chodorów 1855 (CPAHU Lwów, FamilySearch – obejrzeć ręcznie); chrzty pozostałych dzieci (Chodorów 1855, 1860, 1861); księgi Rozdołu (AGAD 301).',
 1, 'otwarte');
