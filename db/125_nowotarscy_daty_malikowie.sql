-- Porcja 125 (31.12.2026): Nowotarscy – zgon Apolonii z Dembińskich (Lwów 1887), zgony dzieci w Chodorowie (1858, 1862),
-- Aleksander Franciszek (1860–1923, Łomża); Adam Nowotarski z Radomia; Malikowie – ślub Jana Malika i Ewy Dębskiej (Wrzos/Wirówek 1920).
-- Źródła: Geneteka (pojedyncze wyszukiwania), AGAD metrykalia lwowskie (skan oglądany). Skanów nie kopiujemy.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, kraj, parafia, uwagi) values
  ('lwow', 'Lwów', 'miasto', null, 'lwowski', 'obw. lwowski', 'Ukraina', null,
   'W szpitalu powszechnym zmarła w 1887 r. Apolonia Nowotarska z Dembińskich.'),
  ('lomza', 'Łomża', 'miasto', 'Łomża', 'łomżyński', 'podlaskie', 'Polska', 'Łomża',
   'Tu zmarł w 1923 r. Aleksander Franciszek Nowotarski, brat Kazimierza.'),
  ('wirowek', 'Wirówek', 'wieś', 'Przytyk', 'radomski', 'mazowieckie', 'Polska', 'Wrzos',
   'Wieś w parafii Wrzos. Tu wzięli ślub Jan Malik i Ewa Dębska (1920). Zapewne to „Wir” podawany jako miejsce urodzenia Zofii Nowotarskiej.');

update osoba set zg_data = '1887-08-03', zg_rok = 1887, zg_miejsce = 'lwow', ur_rok = 1829, ur_okolo = true,
  uwagi = uwagi || ' Porcja 125: zmarła 3.08.1887 we Lwowie, w szpitalu powszechnym (dom nr 349), na przepuklinę, lat 58 (ur. ok. 1829). Wpis: „Nowotarska Apollonia vidua Ludovici secretarii nata Dembińska e Białystok(?) oriunda” – wdowa po Ludwiku, sekretarzu, rodem z Białegostoku(?). Akt 471/1887, AGAD 301/847, skan 122.'
where id = 'apolonia-nowotarska-debinska';

update osoba set zg_okolo = true,
  uwagi = uwagi || ' Porcja 125: zmarł przed 3.08.1887 (żona wtedy wdową; w akcie zgonu nazwany „secretarius” – sekretarz, zapewne dworski lub urzędowy). Zgonu nie znaleziono w indeksach Geneteki (Ukraina 1855–1915).'
where id = 'ludwik-nowotarski';

update osoba set
  uwagi = uwagi || ' Porcja 125: brak w zindeksowanych chrztach Ukrainy 1850–1885 i w zgonach podkarpackich 1885–1950 oraz mazowieckich 1910–1960. Rodzeństwo: Stanisław Jan (ur. 1855, zm. 1858) i Maria Jadwiga Józefa (ur. 1861, zm. 1862) zmarli w dzieciństwie w Chodorowie; Michał Ludwik (ur. 1857 w Rozdole); Aleksander Franciszek (1860–1923).'
where id = 'kazimierz-nowotarski';

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne,
                   zg_data, zg_rok, zg_okolo, zg_miejsce, zyje, rod, pewnosc, uwagi) values
  ('aleksander-nowotarski-1860', 'Aleksander Franciszek', 'Nowotarski', null, 'M', null, 1860, false, 'chodorow', true,
   null, 1923, false, 'lomza', false, '{nowotarski}', 'prawdopodobne',
   'Brat Kazimierza, syn Ludwika i Apolonii z Dembińskich. Ur. 1860 w Chodorowie. Żonaty 1) 1884 we Lwowie (par. św. Andrzeja) z Józefą Sikorską – córka Jadwiga zm. 1887 w Podhajczykach; 2) 26.11.1886 w Podhajczykach (par. Wyżniany) z Amalią Marianną Muhln. Zmarł 1923 w Łomży w wieku 63 lat (akt 69/1923, żona Maria z d. Muhln).'),
  ('jakub-malik', 'Jakub', 'Malik', null, 'M', null, null, false, null, false,
   null, null, false, null, false, '{nowotarski}', 'prawdopodobne', 'Ojciec Jana Malika (wg indeksu ślubu Wrzos 33/1920).'),
  ('katarzyna-malik-safarz', 'Katarzyna', 'Malik', 'Safarz', 'K', null, null, false, null, false,
   null, null, false, null, false, '{nowotarski}', 'prawdopodobne', 'Matka Jana Malika (wg indeksu ślubu Wrzos 33/1920). Nazwisko w indeksie „Safarz” (może Szafarz).'),
  ('andrzej-debski', 'Andrzej', 'Dębski', null, 'M', null, null, false, null, false,
   null, null, false, null, false, '{nowotarski}', 'prawdopodobne', 'Ojciec Ewy Malik z Dębskich (wg indeksu ślubu Wrzos 33/1920).'),
  ('zofia-debska-idzikowska', 'Zofia', 'Dębska', 'Idzikowska', 'K', null, null, false, null, false,
   null, null, false, null, false, '{nowotarski}', 'prawdopodobne', 'Matka Ewy Malik z Dębskich (wg indeksu ślubu Wrzos 33/1920).');

update osoba set pewnosc = 'prawdopodobne',
  uwagi = 'Ojciec Marianny Cieślik. Syn Jakuba Malika i Katarzyny z domu Safarz. Ślub 20.10.1920 w parafii Wrzos (Wirówek) z Ewą Dębską (Geneteka, akt 33/1920) – w księgach „Malik”, nie „Molik”.'
where id = 'jan-malik';

update osoba set nazwisko_rodowe = 'Dębska', pewnosc = 'prawdopodobne',
  uwagi = 'Matka Marianny Cieślik. Z domu Dębska, córka Andrzeja Dębskiego i Zofii z Idzikowskich. Ślub z Janem Malikiem 20.10.1920 w parafii Wrzos (Wirówek).'
where id = 'ewa-malik';

update osoba set uwagi = uwagi || ' Porcja 125: rodzice Jan Malik i Ewa Dębska pobrali się w 1920 r. w Wirówku, par. Wrzos – nazwisko w księgach „Malik”. Akt urodzenia z 1926 r. nie jest zindeksowany (indeksy urodzeń z okolicy kończą się ok. 1924).'
where id = 'marianna-cieslik-1926';

update osoba set uwagi = uwagi || ' Porcja 125: „Wir” to najpewniej Wirówek w parafii Wrzos (gm. Przytyk), skąd pochodzili dziadkowie Malikowie.'
where id = 'zofia-nowotarska-1947';

update malzenstwo set data = '1920-10-20', rok = 1920, miejsce = 'wirowek', pewnosc = 'prawdopodobne',
  uwagi = 'Parafia Wrzos, akt 33/1920 (indeks Geneteki; skan na FamilySearch, nie oglądany). Imiona obojga, nazwisko Malik i parafia zgadzają się z przekazem rodzinnym.'
where a = 'jan-malik' and b = 'ewa-malik';

insert into malzenstwo (a, b, data, rok, miejsce, kolejnosc_b, pewnosc, uwagi) values
  ('jakub-malik', 'katarzyna-malik-safarz', null, null, null, null, 'prawdopodobne', null),
  ('andrzej-debski', 'zofia-debska-idzikowska', null, null, null, null, 'prawdopodobne', null);

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('aleksander-nowotarski-1860', 'ludwik-nowotarski', 'prawdopodobne', 'Indeksy: chrzest Chodorów 1860, ślub Wyżniany 1886, zgon Łomża 1923 – rodzice Ludwik i Apolonia Dębińska.'),
  ('aleksander-nowotarski-1860', 'apolonia-nowotarska-debinska', 'prawdopodobne', 'Jak wyżej; w akcie zgonu 1923 „Apolonia Dębińska”.'),
  ('jan-malik', 'jakub-malik', 'prawdopodobne', 'Indeks ślubu Wrzos 33/1920.'),
  ('jan-malik', 'katarzyna-malik-safarz', 'prawdopodobne', 'Indeks ślubu Wrzos 33/1920.'),
  ('ewa-malik', 'andrzej-debski', 'prawdopodobne', 'Indeks ślubu Wrzos 33/1920.'),
  ('ewa-malik', 'zofia-debska-idzikowska', 'prawdopodobne', 'Indeks ślubu Wrzos 33/1920.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:agad-301-847:lwow-szpital:1887:471', 'akt zgonu', 'Zgon Apolonii Nowotarskiej z Dembińskich, Lwów – szpital powszechny 471/1887 (AGAD, zesp. 301, sygn. 847, skan 122)', 1887, '471', 'Lwów – szpital powszechny', 'Lwów', 'łaciński',
   '{"zgon":"3 VIII 1887","pogrzeb":"5 VIII 1887","dom":"349","zmarla":"Nowotarska Apollonia vidua Ludovici secretarii nata Dembińska e Białystok(?) oriunda","wyznanie":"katolickie","plec":"żeńska","wiek":"58 lat","choroba":"hernia"}',
   'Apolonia Nowotarska, wdowa po Ludwiku, sekretarzu, z domu Dembińska, rodem z Białegostoku (?); zmarła 3 sierpnia 1887, pochowana 5 sierpnia; lat 58; przyczyna: przepuklina.',
   'http://agadd.home.net.pl/metrykalia/301/sygn.%20847/pages/PL_1_301_847_0122.htm', '2026-12-31 17:22+01', 'browser',
   'Znaleziony przez Geneteka (D, Ukraina, Nowotarski 1855–1915: „Apolonia Nowotarska, wiek 58, skan 122”). Skan AGAD tylko oglądany. Wdowieństwo po Ludwiku i nazwisko Dembińska potwierdzają tożsamość.'),
  ('geneteka:ukraina:D:nowotarski-chodorow-1858-1862', 'indeks zgonów', 'Geneteka: zgony dzieci Ludwika Nowotarskiego i Apolonii Dembińskiej, Chodorów 1858 i 1862', 1862, null, 'Chodorów', 'Chodorów', 'polski',
   '{"zgony":["1858 Chodorów: Stanisław Nowotarski (Ludwik, Apolonia Dembińska) – FS ark 3:1:33SQ-GRQ7-NHZ i=106","1862 Chodorów: Maria Nowotarski (Ludwik, Apolonia Dembińska) – FS ark 3:1:33SQ-GRQ7-F2S i=53"],"ksiegi":"CPAHU we Lwowie"}', null,
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=D&w=21uk&rid=D&search_lastname=Nowotarski&from_date=1855&to_date=1915', '2026-12-31 17:21+01', 'browser',
   'Same indeksy. Stanisław (ur. 1855) i Maria (ur. 1861) zmarli w dzieciństwie.'),
  ('geneteka:lomza:1923:D:69', 'indeks: akt zgonu', 'Geneteka: zgon Aleksandra Nowotarskiego, Łomża 69/1923', 1923, '69', 'Łomża', 'Łomża', 'polski',
   '{"zmarly":"Aleksander Nowotarski, s. Ludwika i Apolonii Dębińskiej, l. 63","zona":"Maria z d. Muhln","ksiegi":"AP w Białymstoku Oddział w Łomży","skan":"skanoteka id775-sy1923-kt3"}', null,
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=D&w=10pl&rid=D&search_lastname=Nowotarski&search_lastname2=D%C4%99bi%C5%84ska', '2026-12-31 17:27+01', 'browser',
   'Sam indeks. Wiek 63 = ur. 1860 jak Aleksander Franciszek z Chodorowa; żona Muhln jak w ślubie 1886.'),
  ('geneteka:wrzos:1920:S:33', 'indeks: akt ślubu', 'Geneteka: ślub Jana Malika i Ewy Dębskiej, Wrzos 33/1920', 1920, '33', 'Wrzos', 'Wirówek', 'polski',
   '{"data":"20.10.1920","miejscowosc":"Wirówek","pan_mlody":"Jan Malik, syn Jakuba i Katarzyny Safarz","panna_mloda":"Ewa Dębska, córka Andrzeja i Zofii Idzikowskiej","ksiegi":"Archiwum Parafialne (skan na FamilySearch)"}', null,
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=S&w=07mz&rid=S&search_lastname=Malik&search_name=Jan&search_name2=Ewa&from_date=1900&to_date=1930', '2026-12-31 17:43+01', 'browser',
   'Sam indeks. Zgodne z przekazem rodzinnym: Jan i Ewa, nazwisko Malik, parafia Wrzos (tam pochowani Cieślikowie), sześć lat przed urodzeniem Marianny.'),
  ('geneteka:radom-nmp:1936:D:102', 'indeks: akt zgonu', 'Geneteka: zgon Jana Nowotarskiego, syna Adama i Janiny Jaworowskiej, Radom – par. Opieki NMP 102/1936', 1936, '102', 'Radom – Opieki NMP', 'Radom', 'polski',
   '{"zmarly":"Jan Nowotarski, s. Adama i Janiny Jaworowskiej","data_zgonu":"04.06.1936"}', null,
   'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=D&w=07mz&rid=D&search_lastname=Nowotarski&from_date=1910&to_date=1960', '2026-12-31 17:33+01', 'browser',
   'Wskazuje rodzinę Adama Nowotarskiego (geometry, świadka na ślubie Tadeusza 1939) w Radomiu. Pokrewieństwo z Tadeuszem nieustalone – nie wpisujemy go do drzewa.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz from dokument d join (values
  ('skan:agad-301-847:lwow-szpital:1887:471', 'apolonia-nowotarska-debinska', 'zmarła', 'prawdopodobne', 'Wdowa po Ludwiku, z domu Dembińska, 58 l.'),
  ('skan:agad-301-847:lwow-szpital:1887:471', 'ludwik-nowotarski', 'wymieniony', 'prawdopodobne', 'Zmarły mąż, „secretarius”.'),
  ('geneteka:ukraina:D:nowotarski-chodorow-1858-1862', 'ludwik-nowotarski', 'ojciec', 'prawdopodobne', 'Ojciec zmarłych dzieci.'),
  ('geneteka:ukraina:D:nowotarski-chodorow-1858-1862', 'apolonia-nowotarska-debinska', 'matka', 'prawdopodobne', 'Matka zmarłych dzieci.'),
  ('geneteka:lomza:1923:D:69', 'aleksander-nowotarski-1860', 'zmarły', 'prawdopodobne', 'Syn Ludwika i Apolonii Dębińskiej, 63 l.'),
  ('geneteka:lomza:1923:D:69', 'ludwik-nowotarski', 'ojciec', 'prawdopodobne', 'Ojciec zmarłego.'),
  ('geneteka:lomza:1923:D:69', 'apolonia-nowotarska-debinska', 'matka', 'prawdopodobne', 'Matka zmarłego.'),
  ('geneteka:chodorow:nowotarski-debinska:1855-1861', 'aleksander-nowotarski-1860', 'dziecko', 'prawdopodobne', 'Chrzest Chodorów 1860; śluby 1884 i 1886.'),
  ('geneteka:wrzos:1920:S:33', 'jan-malik', 'pan młody', 'prawdopodobne', 'Jan Malik, s. Jakuba i Katarzyny Safarz.'),
  ('geneteka:wrzos:1920:S:33', 'ewa-malik', 'panna młoda', 'prawdopodobne', 'Ewa Dębska.'),
  ('geneteka:wrzos:1920:S:33', 'jakub-malik', 'ojciec', 'prawdopodobne', 'Ojciec pana młodego.'),
  ('geneteka:wrzos:1920:S:33', 'katarzyna-malik-safarz', 'matka', 'prawdopodobne', 'Matka pana młodego.'),
  ('geneteka:wrzos:1920:S:33', 'andrzej-debski', 'ojciec', 'prawdopodobne', 'Ojciec panny młodej.'),
  ('geneteka:wrzos:1920:S:33', 'zofia-debska-idzikowska', 'matka', 'prawdopodobne', 'Matka panny młodej.'),
  ('geneteka:radom-nmp:1936:D:102', 'tadeusz-nowotarski-1913', 'brak wpisu', 'niepewne', 'Rodzina Adama Nowotarskiego z Radomia – możliwi krewni Tadeusza.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update pytanie set status = 'rozwiazane',
  wynik = 'Porcja 125: w księgach „Malik”. Rodzice Jan Malik (s. Jakuba i Katarzyny Safarz) i Ewa Dębska (c. Andrzeja i Zofii Idzikowskiej) wzięli ślub 20.10.1920 w Wirówku, par. Wrzos. Akt urodzenia Marianny (1926) niezindeksowany – zapewne par. Wrzos.'
where id = 89;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 125: Adam Nowotarski z żoną Janiną z Jaworowskich mieszkał w Radomiu (syn Jan zm. 1936, par. Opieki NMP). Aleksander, brat Kazimierza, zm. 1923 w Łomży.'
where id = 90;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 125: Apolonia była rodem z Białegostoku(?) – szukać ślubu 1855 także pod kątem jej pochodzenia; Ludwik w 1887 r. już nie żył, tytułowany „sekretarz”.'
where id = 91;
