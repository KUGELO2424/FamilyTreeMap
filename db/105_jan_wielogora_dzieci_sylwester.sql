-- Porcja 105 (31.12.2026): szukanie Sylwestra Kucharskiego (chrzestny Józefa 1903) i urodzenia Jana (ok. 1900).
-- Wynik uboczny: dwoje dzieci Jana Kucharskiego z Wielogóry (brata Józefa, stryja Franciszka) i Katarzyny z Jóźwików – Marceli 1873, Józef 1874.

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, ur_data, ur_rok, ur_okolo, ur_miejsce, zyje, rod, pewnosc, uwagi) values
  ('marceli-kucharski-1873', 'Marceli', 'Kucharski', null, 'M', '1873-01-12', 1873, false, 'wielogora', false, '{kucharski}', 'pewne',
   'Syn Jana Kucharskiego (30 l.), włościanina z Wielogóry, i Katarzyny z Jóźwików (29 l.). Ur. 31.12.1872/12.01.1873 o 1 w nocy w Wielogórze, ochrzczony 1/13.01.1873 w Wsoli; chrzestni Franciszek Sałaciński (?) i Jadwiga Gilewska (?) (Wsola 7/1873, skan). Stryjeczny brat Franciszka Kucharskiego (zm. 1936). Dalsze losy nieznane.'),
  ('jozef-kucharski-1874', 'Józef', 'Kucharski', null, 'M', '1874-03-04', 1874, false, 'wielogora', false, '{kucharski}', 'pewne',
   'Syn Jana Kucharskiego (30 l.) z Wielogóry i Katarzyny z Jóźwików (29 l.). Ur. 20.02/4.03.1874 o 3 rano w Wielogórze; chrzestni Tomasz Szczepański (?) i Paulina Kryszek (?) (Wsola 18/1874, skan). Stryjeczny brat Franciszka Kucharskiego. Dalsze losy nieznane.');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('marceli-kucharski-1873', 'jan-kucharski-wielogora-1842', 'pewne', 'Akt Wsola 7/1873: ojciec Jan Kucharski z Wielogóry, 30 l. (ur. 1842), matka Katarzyna z Jóźwików – zgodne z aktem ślubu 20/1864.'),
  ('jozef-kucharski-1874', 'jan-kucharski-wielogora-1842', 'pewne', 'Akt Wsola 18/1874: ojciec Jan Kucharski z Wielogóry, matka Katarzyna z Jóźwików, 29 l.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('skan:wsola:1873:U:7', 'akt urodzenia',
   'Akt urodzenia Marcelego Kucharskiego, syna Jana i Katarzyny z Jóźwików, Wielogóra, Wsola 7/1873', 1873, '7', 'Wsola', 'Wielogóra', 'rosyjski',
   '{"spisano":"1/13 stycznia 1873, godz. 4 po południu, Wsola","ojciec":"Jan Kucharski, 30 l., włościanin w Wielogórze","swiadkowie":"Franciszek Sałaciński (?), 22 l., i Jakub Sałaciński (?), 5x l., włościanie z Wielogóry","urodzony":"wczoraj [31.12.1872/12.01.1873], godz. 1 w nocy, Wielogóra","matka":"Katarzyna z Jóźwików, 29 l.","imie":"Marceli","chrzestni":"Franciszek Sałaciński (?) i Jadwiga Gilewska (?)","margines":"Marcelli Kucharski, Wielogóra, z Jana i Katarzyny z Józwików, ur. 31.12.1872"}',
   'Działo się we wsi Wsola 1 (13) stycznia 1873 r. o 4 po południu. Stawił się Jan Kucharski, lat 30, włościanin zamieszkały we wsi Wielogóra, w obecności Franciszka Sałacińskiego (?), lat 22, i Jakuba Sałacińskiego (?), lat 5x, włościan tejże wsi, i okazał Nam dziecię płci męskiej, oświadczając, że urodziło się wczoraj o 1 w nocy w Wielogórze z jego prawowitej żony Katarzyny z Jóźwików, lat 29. Dziecięciu temu na chrzcie świętym nadano imię Marceli, a chrzestnymi byli Franciszek Sałaciński (?) i Jadwiga Gilewska (?) z Wielogóry. Akt ten oświadczającemu i świadkom niepiśmiennym przeczytano i przez Nas tylko podpisano. Ks. Franciszek Brzozowski (?).',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2932813', '{/skany/wsola_1873_U_7.jpg}', '2026-12-31 12:59+01', 'browser',
   'AP Radom 58/174/0/1/42 (duplikat Wsola 1873), skan 4, prawa strona u góry. Skorowidz urodzeń 1873 (skan 20): „Kucharski Marcel 7”. Pismo trudne – nazwiska świadków niepewne.'),
  ('skan:wsola:1874:U:18', 'akt urodzenia',
   'Akt urodzenia Józefa Kucharskiego, syna Jana i Katarzyny z Jóźwików, Wielogóra, Wsola 18/1874', 1874, '18', 'Wsola', 'Wielogóra', 'rosyjski',
   '{"spisano":"21 lutego/5 marca 1874, godz. 8 rano, Wsola","ojciec":"Jan Kucharski, służący (?) w Wielogórze, 30 l.","swiadkowie":"Tomasz Szczepański (?), 23 l., i Wojciech Magdzik, 48 l., włościanie z Wielogóry","urodzony":"20 lutego/4 marca 1874, godz. 3 rano, Wielogóra","matka":"Katarzyna z Jóźwików, 29 l.","imie":"Józef","chrzestni":"Tomasz Szczepański (?) i Paulina Kryszek (?)"}',
   'Działo się we wsi Wsola 21 lutego (5 marca) 1874 r. o 8 rano. Stawił się Jan Kucharski, zamieszkały w Wielogórze, lat 30, w obecności Tomasza Szczepańskiego (?), lat 23, i Wojciecha Magdzika, lat 48, włościan w Wielogórze zamieszkałych, i okazał Nam dziecię płci męskiej, oświadczając, że urodziło się w Wielogórze 20 lutego (4 marca) tego roku o 3 rano z jego prawowitej żony Katarzyny z Jóźwików, lat 29. Dziecięciu temu na chrzcie świętym nadano imię Józef, a chrzestnymi byli wyżej wymieniony Tomasz Szczepański (?) i Paulina Kryszek (?). Akt ten obecnym z powodu niepiśmienności przeczytano i przez Nas podpisano. Administrator parafii Wsola, ks. Piotr Mazewski.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2932814', '{/skany/wsola_1874_U_18.jpg}', '2026-12-31 13:00+01', 'browser',
   'AP Radom 58/174/0/1/43 (duplikat Wsola 1874), skan 6, lewa strona na dole. Skorowidz urodzeń 1874 (skan 22): „Kucharski Józef 18”. Wojciech Magdzik był też świadkiem chrztu Leona (syna Józefa) w 1878 r.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('skan:wsola:1873:U:7', 'marceli-kucharski-1873', 'urodzony', 'pewne', 'Marceli, ur. 12.01.1873 n. st.'),
  ('skan:wsola:1873:U:7', 'jan-kucharski-wielogora-1842', 'ojciec', 'pewne', 'Jan Kucharski, 30 l., Wielogóra; żona Katarzyna z Jóźwików.'),
  ('skan:wsola:1874:U:18', 'jozef-kucharski-1874', 'urodzony', 'pewne', 'Józef, ur. 4.03.1874 n. st.'),
  ('skan:wsola:1874:U:18', 'jan-kucharski-wielogora-1842', 'ojciec', 'pewne', 'Jan Kucharski, 30 l., Wielogóra; żona Katarzyna z Jóźwików, 29 l.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 105: dalsze dzieci ze skanów – Marceli (Wsola 7/1873) i Józef (Wsola 18/1874); w obu aktach Jan ma 30 l., żona Katarzyna z Jóźwików 29 l. Możliwy ojciec Sylwestra Kucharskiego, chrzestnego Józefa (Radom 1415/1903) – niepotwierdzone, lata 1879–1893 Wsoli bez skanów.'
  where id = 'jan-kucharski-wielogora-1842';

update osoba set uwagi = uwagi || ' Porcja 105: urodzenia nie ma w skorowidzach Radomia św. Jana 1899 (jedn. 2930144, skany 297–299) ani 1900 (jedn. 2930146, skan 309) – może ochrzczony w innej parafii (Wsola? 1894–1900 bez skanów) albo wiek w akcie zgonu zaokrąglony.'
  where id = 'jan-kucharski-1900';

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (76, 'jozef-kucharski-1903', 'Kim był Sylwester Kucharski, chrzestny Józefa (Radom 1415/1903)? Brat, kuzyn Franciszka?', 'Geneteka (mazowieckie, wszystkie, 1840–1950) nie zna Sylwestra z okolic Radomia; Wsola 1873–1878 – brak. Kandydat: syn Jana Kucharskiego i Katarzyny z Jóźwików, ur. 1879–1893 w Wielogórze (brak skanów – Metryki PTG, FamilySearch, AP Radom na miejscu). Trop poboczny: Józef Kucharski s. Sylwestra i Marianny Kalisz, ślub Oleksów 30/1914.', 3, 'otwarte'),
  (77, 'jan-kucharski-1900', 'Gdzie i kiedy urodził się Jan, syn Franciszka i Katarzyny z Bulskich (zm. 1906, 6 l.)?', 'Brak w skorowidzach Radomia św. Jana 1899 i 1900. Sprawdzić 1898 i 1901 (jedn. 2930142?, 2930148), Wsolę 1899–1900 (bez skanów online) i Jedlińsk.', 3, 'otwarte');
