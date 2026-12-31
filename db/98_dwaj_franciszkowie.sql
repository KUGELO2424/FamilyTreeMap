-- Porcja 98 (31.12.2026): w Radomiu żyło jednocześnie dwóch Franciszków Kucharskich, synów Józefa z Wielogóry.
-- 1) Franciszek ur. 24.01.1869 (Wsola 3/1869), syn Józefa i Katarzyny z Majewskich – ślub Radom św. Jan 187/1891 z Katarzyną Bujską; dzieci 1894–1906.
-- 2) Nasz Franciszek (zm. 1936), mąż Walerii z Herników, „syn Józefa i Magdaleny z Bocheńskich” – dzieci 1896–1916.
-- Poprawka porcji 97: Franciszek z 1869 r. to nie nasz przodek, tylko (najpewniej) jego przyrodni brat.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('skan:radom-jan:1891:M:187', 'akt ślubu',
   'Akt ślubu Franciszka Kucharskiego (ur. w Wielogórze, syn Józefa i Katarzyny z Majewskich) i Katarzyny Bujskiej, Radom św. Jan 187/1891', 1891, '187', 'Radom św. Jan', 'Radom', 'rosyjski',
   '{"spisano":"23 października / 4 listopada 1891, godz. 4 po południu, Radom","swiadkowie":"Franciszek Strużyk, robotnik, 29 l., i Filip Strużyk, kolonista, 35 l., z Radomia","pan_mlody":"Franciszek Kucharski, kawaler, służący z Radomia, syn Józefa i Katarzyny z Majewskich, urodzony w Wielogórze parafii Wsola, 22 l.","panna_mloda":"Katarzyna Bujska, panna, służąca z Radomia, córka Franciszka i Anny z Molgów, urodzona w Pańcuchach (?), 27 l.","zapowiedzi":"18 i 25 października oraz 1 listopada 1891 (n.s.) w kościele parafialnym w Radomiu","intercyza":"nie zawarto","slubu_udzielil":"ks. Franciszek Wilczyński, wikariusz"}',
   'Działo się w Radomiu 23 października / 4 listopada 1891 r. o 4 po południu. W obecności świadków Franciszka Strużyka, robotnika, 29 l., i Filipa Strużyka, kolonisty, 35 l., w Radomiu mieszkających, zawarto dziś religijny związek małżeński między Franciszkiem Kucharskim, kawalerem, służącym z Radomia, synem Józefa i Katarzyny z Majewskich, urodzonym w Wielogórze parafii Wsola, lat 22, a Katarzyną Bujską, panną, służącą z Radomia, córką Franciszka i Anny z Molgów, urodzoną w Pańcuchach (?), lat 27. Ślub poprzedziły trzy zapowiedzi w tutejszym kościele parafialnym. Intercyzy nie zawarto. Ślubu udzielił ks. Franciszek Wilczyński, miejscowy wikariusz. Strony niepiśmienne.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2930134', '{/skany/radom-jan_1891_M_187.jpg}', '2026-12-31 12:05+01', 'browser',
   'AP Radom 58/156/0/1/72 (duplikat Radom 1891), skan 265 z 347, lewa strona (s. 503), u góry. Indeks Geneteki: data ślubu 04.11.1891. Nazwa miejsca urodzenia panny młodej odczytana niepewnie.'),
  ('geneteka:radom-jan:1894-1906:franciszek-bulska', 'indeks: akty urodzeń i zgonów',
   'Indeks Geneteki: dzieci Franciszka Kucharskiego i Katarzyny Bulskiej (Bujskiej), Radom św. Jan 1894–1906', 1906, null, 'Radom św. Jan', 'Radom', 'polski',
   '{"urodzenia":["Franciszka, ur. 09.03.1894 (249/1894)","Józef, ur. 04.11.1903 (1415/1903)"],"zgony":["Adam, zm. 02.09.1905 (862/1905)","Jan, zm. 21.10.1906 (762/1906)"],"rodzice":"Franciszek Kucharski i Katarzyna Bulska"}',
   null, 'https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=B&w=07mz&rid=B&search_lastname=Kucharski&search_lastname2=Bulska&from_date=1891&to_date=1912', '{}', '2026-12-31 12:20+01', 'browser',
   'Tylko indeks. „Bulska” w indeksie = Bujska z aktu ślubu 187/1891 (ten sam Franciszek, Radom). W tych samych latach nasz Franciszek miał dzieci z Walerią Hernik (Stanisław 415/1905, Zofia 989/1907) – to dwie różne rodziny.');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, ur_data, ur_rok, ur_okolo, ur_miejsce, zyje, rod, pewnosc, uwagi) values
  ('franciszek-kucharski-1869', 'Franciszek', 'Kucharski', null, 'M', '1869-01-24', 1869, false, 'wielogora', false, '{kucharski}', 'pewne',
   'Syn Józefa Kucharskiego z Wielogóry i Katarzyny z Majewskich, ur. 24.01.1869 w Wielogórze (Wsola 3/1869). Służący w Radomiu; 4.11.1891 ożenił się w Radomiu (św. Jan 187/1891) z Katarzyną Bujską. Dzieci (indeks Geneteki): Franciszka 1894, Józef 1903, Adam (zm. 1905), Jan (zm. 1906). To nie jest nasz przodek Franciszek (mąż Walerii z Herników) – obaj żyli w Radomiu jednocześnie. Najpewniej jego przyrodni brat.'),
  ('katarzyna-kucharska-bujska', 'Katarzyna', 'Kucharska', 'Bujska', 'K', null, 1864, true, null, false, '{kucharski}', 'pewne',
   'Córka Franciszka Bujskiego i Anny z Molgów, ur. ok. 1864 w Pańcuchach (?). Służąca w Radomiu; 4.11.1891 poślubiła Franciszka Kucharskiego (Radom św. Jan 187/1891). W indeksach dzieci zapisana jako „Bulska”.');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('franciszek-kucharski-1869', 'jozef-kucharski-ojciec-franciszka', 'pewne', 'Akty Wsola 3/1869 i Radom 187/1891: syn Józefa i Katarzyny z Majewskich, ur. w Wielogórze.'),
  ('franciszek-kucharski-1869', 'katarzyna-kucharska-majewska', 'pewne', 'Akty Wsola 3/1869 i Radom 187/1891.');

insert into malzenstwo (a, b, data, rok, miejsce, pewnosc, uwagi) values
  ('franciszek-kucharski-1869', 'katarzyna-kucharska-bujska', '1891-11-04', 1891, 'radom', 'pewne', 'Radom św. Jan 187/1891.');

-- Akt 3/1869 przechodzi z naszego Franciszka na Franciszka ur. 1869.
update dowod set osoba = 'franciszek-kucharski-1869', rola = 'urodzony', pewnosc = 'pewne',
  uzasadnienie = 'Ten sam Franciszek w akcie ślubu Radom 187/1891 (syn Józefa i Katarzyny z Majewskich, ur. w Wielogórze, 22 l.).'
  where osoba = 'franciszek-kucharski-1865' and dokument = (select id from dokument where klucz = 'skan:wsola:1869:U:3');

delete from rodzic where dziecko = 'franciszek-kucharski-1865' and rodzic = 'katarzyna-kucharska-majewska';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('skan:radom-jan:1891:M:187', 'franciszek-kucharski-1869', 'pan młody', 'pewne', 'Syn Józefa i Katarzyny z Majewskich, ur. w Wielogórze, 22 l.'),
  ('skan:radom-jan:1891:M:187', 'katarzyna-kucharska-bujska', 'panna młoda', 'pewne', 'Córka Franciszka i Anny z Molgów, 27 l.'),
  ('skan:radom-jan:1891:M:187', 'jozef-kucharski-ojciec-franciszka', 'ojciec pana młodego', 'pewne', 'Józef, ojciec; Wielogóra, parafia Wsola.'),
  ('skan:radom-jan:1891:M:187', 'katarzyna-kucharska-majewska', 'matka pana młodego', 'pewne', 'Katarzyna z Majewskich.'),
  ('geneteka:radom-jan:1894-1906:franciszek-bulska', 'franciszek-kucharski-1869', 'ojciec', 'prawdopodobne', 'Tylko indeks.'),
  ('geneteka:radom-jan:1894-1906:franciszek-bulska', 'katarzyna-kucharska-bujska', 'matka', 'prawdopodobne', 'Tylko indeks („Bulska”).')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 98 – POPRAWKA: Franciszek ur. 1869 (Wsola 3/1869) to inny człowiek – w 1891 r. ożenił się w Radomiu z Katarzyną Bujską (187/1891) i miał z nią dzieci w latach 1894–1906, gdy nasz Franciszek miał dzieci z Walerią (1896–1916). Nasz Franciszek to więc najpewniej, jak mówi akt zgonu, syn Józefa i Magdaleny z Bocheńskich, czyli z drugiego małżeństwa Józefa (ślub 16.05.1875), a przyrodni brat Franciszka z 1869 r. W skorowidzach urodzeń Wsoli 1876, 1877 i 1878 Franciszka Kucharskiego nie ma (są: 1876 – Józef 31, Józefa 42, Andrzej 70; 1878 – Leon 22); lata 1879–1893 Wsoli są bez skanów. Wiek w aktach (42 l. w 1910, ur. 1865 wg 1936) byłby wtedy zawyżony – do sprawdzenia.'
  where id = 'franciszek-kucharski-1865';

update pytanie set tresc = 'Kiedy urodził się nasz Franciszek Kucharski (zm. 1936), syn Józefa i Magdaleny z Bocheńskich, i kiedy poślubił Walerię Hernik?',
  jak_sprawdzic = 'Franciszek ur. 1869 (Wsola 3/1869) to inna osoba (ślub z Katarzyną Bujską, Radom 187/1891). Urodzenie naszego Franciszka szukać w Wsoli po 1878 r. (1879–1893 bez skanów w Szukajwarchiwach – sprawdzić Metryki/FamilySearch) i w okolicznych parafiach (Jedlińsk, Radom). Ślub z Walerią: Geneteka go nie ma (× Hernik, × Terlicka); skorowidze ślubów Radomia ok. 1895–1909.'
  where id = 74;

update osoba set uwagi = uwagi || ' Porcja 98 – poprawka: Magdalena nie była macochą naszego Franciszka, tylko najpewniej jego matką; „macochą” była dla Franciszka ur. 1869 (syna Katarzyny z Majewskich), który w 1891 r. ożenił się z Katarzyną Bujską.'
  where id in ('jozef-kucharski-ojciec-franciszka', 'magdalena-kucharska-bochenska');
