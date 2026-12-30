-- Porcja 48 (30.12.2026): urodzenie Józefa Wojtali (Bukówno 2/1843, skan); rodzice Karoliny Siewierskiej w indeksach Geneteki (Nobis);
-- skorowidze ślubów Ciepielowa 1810–1818 bez Karola Klimera.
insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('skan:bukowno:1843:U:2', 'akt urodzenia',
   'Akt urodzenia Józefa Wojtali, Bukówno 1843 (Młodynie)', 1843, '2', 'Bukówno rzymskokatolicka', 'Młodynie', 'polski',
   '{"data":"1843-01-08","dziecko":"Józef","ojciec":"Jan Wojtala, gospodarz, …trzy l. (wiek nieczytelny)","matka":"Petronela z Gajdów, 20 l.","swiadkowie":["Szczepan Stawny (?), sługa","Piotr Karasiński, 43 l., gospodarz"],"chrzestni":["Piotr Karasiński","Maryanna … (Bylgowa ?)"],"skan":"AP Radom 58/128/0/1/25, skan 3; skorowidz skan 13"}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2925944', '2026-12-30 09:15+01', 'browser',
   'Odczytane ze skanu (badania/skany/1843-bukowno-U-2-jozef-wojtala.md). W skorowidzu „Wojtalak (?) Józef”.'),
  ('geneteka:ilza:1828:U:206', 'indeks urodzeń',
   'Indeks: urodzenie Karoliny Siewierskiej, Iłża 1828', 1828, '206', 'Iłża rzymskokatolicka', null, 'polski',
   '{"dziecko":"Karolina Siewierska","ojciec":"Franciszek","matka":"Petronela Nobis","uwagi_indeksu":"1828.00.00"}',
   null, '2026-12-30 09:19+01', 'browser',
   'Geneteka, B, mazowieckie, Siewierski + Nobis 1810–1840: 7 dzieci Franciszka i Petroneli Nobis – Stanisław 1811 Iłża (91), Małgorzata 10.06.1813 Trupienie (Krzyżanowice 12), Helena 22.02.1818 Łączany (Wierzbica 18), Marianna 28.06.1820 Podgórki (Wierzbica 54, matka „Nawisz Nobis”), Walenty 30.01.1823 Trupienie (Krzyżanowice 7), Marianna 1826 Iłża (3), Karolina 1828 Iłża (206). Bez linku do skanu; FamilySearch nie ma urodzeń Iłży 1828.'),
  ('geneteka:krzyzanowice:1823:U:7', 'indeks urodzeń',
   'Indeks: urodzenie Walentego Siewierskiego, Krzyżanowice 1823 (Trupienie)', 1823, '7', 'Krzyżanowice rzymskokatolicka', 'Trupienie', 'polski',
   '{"data_urodzenia":"1823-01-30","dziecko":"Walenty Siewierski","ojciec":"Franciszek","matka":"Petronela Nobis","nr_domu":"2"}',
   'https://www.familysearch.org/ark:/61903/3:1:939V-5299-SK', '2026-12-30 09:19+01', 'browser',
   'Geneteka (jak wyżej). Trupienie – ta sama wieś, w której w 1844 r. rodzice Karoliny byli młynarzami. Skanu nie oglądano.'),
  ('skan:ciepielow:1810-1818:M:skorowidze', 'skorowidz ślubów',
   'Skorowidze ślubów Ciepielowa 1810–1818 (szukanie Karola Klimera)', 1818, null, 'Ciepielów rzymskokatolicka', 'Ciepielów', 'polski',
   '{"lata":"1810–1818","wynik":"brak Klimera wśród panów młodych","pliki":"SkM/SkM-1/SkM-2 jednostek 1810b–1818b"}',
   'https://metryki.genealodzy.pl/metryki.php?op=sy&ar=5&zs=2842d', '2026-12-30 10:05+01', 'browser',
   'Wynik negatywny (badania/skany/1810-1818-ciepielow-M-skorowidze-klimer.md).');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('jan-wojtala-1843', 'Jan', 'Wojtala', null, 'M', false, '{}', 'prawdopodobne', null, null, false, null, false, null, null, null,
   'Ojciec Józefa: akt urodzenia 2/1843 Bukówno (skan) – gospodarz w Młodyniach, wiek nieczytelny (…trzy l.).'),
  ('petronela-gajda', 'Petronela', 'Wojtala', 'Gajda', 'K', false, '{}', 'prawdopodobne', null, 1823, true, null, false, null, null, null,
   'Matka Józefa: akt 2/1843 Bukówno (skan) – „Petronela z Gajdów”, 20 l. Zapewne ta sama co Petronela Wojtalowa, 52 l., zgłaszająca urodzenie wnuczki Maryanny w 1869 (wiek rozbieżny o ok. 6 lat).');

update osoba set rod = (select rod from osoba where id = 'jozef-wojtal') where id in ('jan-wojtala-1843', 'petronela-gajda');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('jozef-wojtal', 'jan-wojtala-1843', 'prawdopodobne', 'Akt 2/1843 Bukówno: Józef ur. w Młodyniach – ta sama wieś co córka Maryanna 1869, rok zgodny z wiekiem (26 l. w 1869, 55 l. w 1898).'),
  ('jozef-wojtal', 'petronela-gajda', 'prawdopodobne', 'Jak wyżej; Petronela Wojtalowa obecna przy urodzeniu Maryanny 1869.');

insert into malzenstwo (a, b, data, rok, miejsce, pewnosc, uwagi) values
  ('jan-wojtala-1843', 'petronela-gajda', null, null, null, 'prawdopodobne', 'Rodzice Józefa (akt 2/1843 Bukówno). Ślub przed 1843 – nie szukano.');

update osoba set ur_data = '1843-01-08', ur_rok = 1843, ur_okolo = false, ur_miejsce = 'mlodynie', ur_miejsce_pewne = false,
  uwagi = uwagi || ' Porcja 48: ur. 08.01.1843 w Młodyniach (akt 2/1843 Bukówno, skan), syn Jana Wojtali, gospodarza, i Petroneli z Gajdów – tożsamość prawdopodobna (wieś, imię, rok).'
where id = 'jozef-wojtal';

update osoba set nazwisko_rodowe = 'Nobis',
  uwagi = uwagi || ' Porcja 48: w Genetece 7 dzieci Franciszka Siewierskiego i Petroneli **Nobis** (1811–1828: Iłża, Trupienie par. Krzyżanowice, Wierzbica), w tym Karolina Iłża 206/1828 i Walenty 1823 Trupienie. Trupienie zgadza się z aktem 1844 – nazwisko Nobis przyjmuję; „Dębska” w akcie 1893 (podane 65 lat później) zapewne błędne. Skanu 206/1828 nie oglądano.'
where id = 'petronela-debska';

update osoba set uwagi = uwagi || ' Porcja 48: Geneteka – 7 dzieci Franciszka i Petroneli Nobis 1811–1828 (Iłża, Trupienie, Łączany i Podgórki par. Wierzbica); rodzina przenosiła się z młynem.'
where id = 'franciszek-siwirski';

update osoba set ur_okolo = false,
  uwagi = uwagi || ' Porcja 48: indeks Iłża 206/1828 – córka Franciszka i Petroneli Nobis (bez daty dziennej, bez skanu).'
where id = 'karolina-siwierska';

update rodzic set uzasadnienie = coalesce(uzasadnienie, '') || ' Porcja 48: indeks Iłża 206/1828 (matka Petronela Nobis).'
where dziecko = 'karolina-siwierska';

update osoba set uwagi = uwagi || ' Porcja 48: skorowidze ślubów Ciepielowa 1810–1818 (Metryki, skany) – Klimera brak.'
where id = 'karol-klimer';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('skan:bukowno:1843:U:2', 'jozef-wojtal', 'dziecko', 'prawdopodobne', 'Józef, ur. 08.01.1843 Młodynie.'),
  ('skan:bukowno:1843:U:2', 'jan-wojtala-1843', 'ojciec', 'pewne', 'Jan Wojtala, gospodarz.'),
  ('skan:bukowno:1843:U:2', 'petronela-gajda', 'matka', 'pewne', 'Petronela z Gajdów, 20 l.'),
  ('geneteka:ilza:1828:U:206', 'karolina-siwierska', 'dziecko', 'prawdopodobne', 'Karolina Siewierska 1828 – wiek zgodny z aktem 1844 (16 l.) i 1893 (63 l.), parafia Iłża zgodna z aktem 1893.'),
  ('geneteka:ilza:1828:U:206', 'franciszek-siwirski', 'ojciec', 'prawdopodobne', 'Franciszek.'),
  ('geneteka:ilza:1828:U:206', 'petronela-debska', 'matka', 'prawdopodobne', 'Petronela Nobis.'),
  ('geneteka:krzyzanowice:1823:U:7', 'franciszek-siwirski', 'ojciec', 'prawdopodobne', 'Franciszek, Trupienie – jak w akcie 1844.'),
  ('geneteka:krzyzanowice:1823:U:7', 'petronela-debska', 'matka', 'prawdopodobne', 'Petronela Nobis, Trupienie.'),
  ('skan:ciepielow:1810-1818:M:skorowidze', 'karol-klimer', 'brak wpisu', 'niepewne', 'Wynik negatywny: brak ślubu Karola w Ciepielowie 1810–1818.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update pytanie set status = 'rozwiazane',
  wynik = 'Nobis (prawdopodobne): Geneteka – 7 dzieci Franciszka i Petroneli Nobis 1811–1828, w tym Karolina Iłża 206/1828 i rodzeństwo w Trupieniu (Krzyżanowice) 1813, 1823. „Dębska” z aktu 1893 uznana za błąd. Miejsce urodzenia: parafia Iłża (wieś nieznana; skanu brak w FamilySearch).'
where osoba = 'karolina-siwierska' and status = 'otwarte';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' 30.12.2026 (porcja 48): skorowidze ślubów Ciepielowa 1810–1818 (Metryki 2842d) – Klimera brak. Dalej: Chotcza (zs 2840d) ok. 1810–1818, Iłża, Odechów (zgon Elżbiety).'
where osoba = 'karol-klimer' and status = 'otwarte';

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet, status) values
  ('jan-wojtala-1843', 'Kiedy i gdzie urodzili się i pobrali Jan Wojtala i Petronela z Gajdów (rodzice Józefa, Młodynie 1843)?',
   'Skorowidze ślubów Bukówna ok. 1835–1842 (Szukajwarchiwach 58/128, jednostki ok. 2925935–2925943); urodzenia rodzeństwa Józefa (Walenty?) w Bukównie 1840–1855; zgony Jana i Petroneli.', 3, 'otwarte');
