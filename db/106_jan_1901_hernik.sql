-- Porcja 106 (31.12.2026): akt urodzenia Jana, syna Franciszka i Katarzyny (Radom 34/1901 – w skorowidzu jako „Kuczarski Jan”),
-- oraz próba ustalenia pochodzenia Walerii z Herników (druga żona Franciszka).

update osoba set ur_data = '1901-01-06', ur_rok = 1901, ur_okolo = false, ur_miejsce = 'radom',
  uwagi = 'Syn Franciszka Kucharskiego i Katarzyny z Bulskich. Ur. 24.12.1900/6.01.1901 o 3 po południu w Radomiu, ochrzczony 31.12.1900/13.01.1901 w kościele św. Jana przez ks. Kalinowskiego; chrzestni Franciszek Czarnecki (?) i Aleksandra Przedwój (?) (Radom św. Jan 34/1901, skan; w skorowidzu i na marginesie błędnie „Kuczarski”). Ojciec – robotnik z Radomia, 30 l.; matka Katarzyna, 28 l., nazwisko rodowe w akcie odczytane jako „Buczewska” (?) – zapewne zniekształcone Bulska/Bujska. Zm. 8/21.09.1906 o 8 wieczorem w Radomiu, „6 lat” (Radom św. Jan 762/1906, skan; indeks Geneteki błędnie podaje 21.10.1906). Zgłaszający: Jan Marcinek (?) i Józef Żuchowski (?). Identyfikator osoby („-1900”) pozostawiony z wcześniejszej szacunkowej daty.'
  where id = 'jan-kucharski-1900';

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('skan:radom-jan:1901:U:34', 'akt urodzenia',
   'Akt urodzenia Jana Kucharskiego, syna Franciszka i Katarzyny, Radom św. Jan 34/1901', 1901, '34', 'Radom św. Jan', 'Radom', 'rosyjski',
   '{"spisano":"31 grudnia 1900/13 stycznia 1901, godz. 10 rano, Radom","ojciec":"Franciszek Kucharski, robotnik z Radomia, 30 l.","swiadkowie":"Franciszek Czarnecki (?) i Józef Przedwój (?), robotnicy z Radomia, pełnoletni","urodzony":"24 grudnia 1900/6 stycznia 1901, godz. 3 po południu, Radom","matka":"Katarzyna z Buczewskich (?), 28 l.","imie":"Jan","chrzcil":"ks. Kalinowski","chrzestni":"Franciszek Czarnecki (?) i Aleksandra Przedwój (?)","margines":"Radom, Kuczarski Jan"}',
   'Działo się w Radomiu 31 grudnia 1900 (13 stycznia 1901) r. o 10 rano. Stawił się Franciszek Kucharski, robotnik z Radomia, lat 30, w obecności Franciszka Czarneckiego (?) i Józefa Przedwoja (?), robotników z Radomia, pełnoletnich, i okazał Nam dziecię płci męskiej, urodzone w Radomiu 24 grudnia (6 stycznia) tego roku o 3 po południu z jego prawowitej żony Katarzyny z Buczewskich (?), lat 28. Dziecięciu temu na chrzcie świętym, odprawionym dnia dzisiejszego przez ks. Kalinowskiego, nadano imię Jan, a chrzestnymi byli Franciszek Czarnecki (?) i Aleksandra Przedwój (?). Akt ten obecnym niepiśmiennym przeczytano i przez Nas podpisano. Ks. Kolhof (?).',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2930148', '{/skany/radom-jan_1901_U_34.jpg}', '2026-12-31 13:05+01', 'browser',
   'AP Radom 58/156/0/1/86 (duplikat urodzeń Radom 1901), skan 9, lewa strona u góry. Maszynowy skorowidz (skan 312): „Kuczarski Jan 34” – nazwisko przekręcone, dlatego wcześniej nie znaleziono aktu. Zgodność z rodziną: ojciec Franciszek, robotnik w Radomiu, 30 l. (ur. 1869), żona Katarzyna; Jan zm. 1906 w wieku 6 lat.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('skan:radom-jan:1901:U:34', 'jan-kucharski-1900', 'urodzony', 'pewne', 'Jan, ur. 6.01.1901 n. st. w Radomiu; zm. 1906 w wieku 6 lat – zgodne.'),
  ('skan:radom-jan:1901:U:34', 'franciszek-kucharski-1865', 'ojciec', 'pewne', 'Franciszek Kucharski, robotnik z Radomia, 30 l. (ur. 1869).'),
  ('skan:radom-jan:1901:U:34', 'katarzyna-kucharska-bujska', 'matka', 'prawdopodobne', 'Katarzyna, 28 l.; nazwisko rodowe odczytane jako „Buczewska” (?) – zapewne zniekształcone Bulska/Bujska.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 106: syn Jan ur. 6.01.1901 w Radomiu (św. Jan 34/1901, w skorowidzu „Kuczarski”); Franciszek podał wiek 30 l.'
  where id = 'franciszek-kucharski-1865';

update osoba set uwagi = uwagi || ' Porcja 106: syn Jan ur. 6.01.1901 (Radom 34/1901); w akcie Katarzyna ma 28 l., nazwisko rodowe zapisane jako „Buczewska” (?).'
  where id = 'katarzyna-kucharska-bujska';

update osoba set uwagi = uwagi || ' Porcja 106: kandydatka Walerya Hernik (córka Ludwika i Tekli Nosowskiej, żona Jana Terlickiego od 1893) ODPADA – zmarła jako Walerya Terlecka w 1894 r. (indeks Geneteki: Radom św. Jan, zgon 759/1894, rodzice Ludwik i Tekla Nosowska). Ludwik i Tekla mieli w Radomiu (Zamłynie) dzieci Jana 1879, Stefana Ludwika 1882, Annę 1884, Stanisławę 1889. Brak urodzenia Walerii Hernik w Genetece (mazowieckie, 1860–1885) i w skorowidzach Wsoli 1873–1877 (tam tylko inni Hernikowie: bliźnięta Małgorzata i Łukasz 1873; Antoni, Dominika, Marianna 1874; Jan, Marianna, Julianna, Walenty, Józefa 1876; Anna, Jan, Zofia 1877). Skorowidza urodzeń Wsoli 1878 nie odnaleziono w jednostce 2932818.'
  where id = 'waleria-kucharska-hernik';

update pytanie set status = 'rozwiazane',
  wynik = 'Radom św. Jan 34/1901 (jedn. 2930148, skan 9): Jan ur. 24.12.1900/6.01.1901 w Radomiu, syn Franciszka (30 l.) i Katarzyny (28 l.). W skorowidzu zapisany jako „Kuczarski Jan”.'
  where id = 77;
