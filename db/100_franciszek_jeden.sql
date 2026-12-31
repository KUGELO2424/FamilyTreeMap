-- Porcja 100 (31.12.2026): POPRAWKA porcji 98 – to jednak JEDEN Franciszek Kucharski.
-- Akt zgonu Radom 7/1904: 1.01.1904 zmarła Katarzyna z Bulskich (Bujskich), zostawiając męża Franciszka (świadek: Józef Kucharski).
-- Akt urodzenia Radom 415/1905: ojciec Franciszek, robotnik, 36 l. (ur. ok. 1869), matka Waleria z Herników.
-- Wiek Franciszka we wszystkich aktach: 22 l. (1891), 36 l. (1905), 42 l. (1910) → ur. 1868/1869 = Wsola 3/1869 (24.01.1869, Wielogóra).
-- Akt zgonu 1936 podaje parafię Wsola (zgadza się) i matkę Magdalenę z Bocheńskich – to macocha, która go wychowała od 6. roku życia.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('skan:radom-jan:1904:Z:7', 'akt zgonu',
   'Akt zgonu Katarzyny Kucharskiej z Bulskich, żony Franciszka, Radom św. Jan 7/1904', 1904, '7', 'Radom św. Jan', 'Radom', 'rosyjski',
   '{"spisano":"20 grudnia 1903 / 2 stycznia 1904, godz. 4 po południu, Radom","swiadkowie":"Józef Kucharski i Antoni Malinowski (?), robotnicy z Radomia","zmarla":"Katarzyna Kucharska z Bulskich, córka Franciszka i nieznanej matki, 33 l.","data_zgonu":"wczoraj [1 stycznia 1904 n.s.], godz. 3 po południu, Radom","pozostawila":"męża Franciszka Kucharskiego"}',
   'Działo się w Radomiu 20 grudnia 1903 / 2 stycznia 1904 r. o 4 po południu. Stawili się Józef Kucharski i Antoni Malinowski (?), robotnicy z Radomia, i oświadczyli, że wczoraj o 3 po południu zmarła w Radomiu Katarzyna Kucharska z domu Bulska, córka Franciszka i nieznanej matki, lat 33, pozostawiwszy owdowiałego męża Franciszka Kucharskiego. Po naocznym przekonaniu się o zejściu Kucharskiej akt ten obecnym niepiśmiennym przeczytano i przez Nas podpisano. Ks. J. Kołaczewski (?).',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2930155', '{/skany/radom-jan_1904_Z_7.jpg}', '2026-12-31 13:30+01', 'browser',
   'AP Radom 58/156/0/1/93 (duplikat akt zaślubionych i zmarłych 1904), skan 66, lewa strona, drugi akt. Indeks Geneteki: D 7/1904, ojciec Franciszek. Wiek 33 l. nie zgadza się z 27 l. przy ślubie w 1891 (ur. ok. 1864) – typowa rozbieżność. Świadek Józef Kucharski to może ojciec Franciszka albo jego przyrodni brat Józef (ur. 1876).'),
  ('skan:radom-jan:1905:U:415', 'akt urodzenia',
   'Akt urodzenia Stanisława Kucharskiego, syna Franciszka i Walerii z Herników, Radom św. Jan 415/1905', 1905, '415', 'Radom św. Jan', 'Radom', 'rosyjski',
   '{"spisano":"27 marca / 9 kwietnia 1905, godz. 1 po południu, Radom","ojciec":"Franciszek Kucharski, robotnik z Radomia, 36 l.","swiadkowie":"Antoni Piwowarski i Józef Szary (?), robotnicy z Radomia","urodzony":"23 marca / 5 kwietnia 1905, godz. 12 w nocy, Radom","matka":"Waleria z Herników, 32 l.","imie":"Stanisław","chrzestni":"Władysław Błaszczyk (?) i Bronisława Pyrka (?)"}',
   'Działo się w Radomiu 27 marca / 9 kwietnia 1905 r. o 1 po południu. Stawił się Franciszek Kucharski, robotnik z Radomia, lat 36, w obecności Antoniego Piwowarskiego i Józefa Szarego (?), robotników z Radomia, i okazał Nam dziecię płci męskiej urodzone w Radomiu 23 marca / 5 kwietnia bieżącego roku o 12 w nocy z jego prawowitej żony Walerii z Herników, lat 32. Dziecięciu temu na chrzcie świętym udzielonym dziś przez ks. Kołaczewskiego (?) nadano imię Stanisław, a chrzestnymi byli Władysław Błaszczyk (?) i Bronisława Pyrka (?). Akt ten obecnym niepiśmiennym przeczytano i przez Nas podpisano.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2930156', '{/skany/radom-jan_1905_U_415.jpg}', '2026-12-31 13:15+01', 'browser',
   'AP Radom 58/156/0/1/94 (duplikat akt urodzonych 1905, t. I, akta 1–498), skan 75, prawa strona u góry.');

-- Scalenie: wszystko z franciszek-kucharski-1869 przechodzi na franciszek-kucharski-1865.
delete from rodzic where dziecko = 'franciszek-kucharski-1865' and rodzic = 'jozef-kucharski-ojciec-franciszka';
update rodzic set dziecko = 'franciszek-kucharski-1865' where dziecko = 'franciszek-kucharski-1869';
update rodzic set uzasadnienie = 'Akty Wsola 3/1869 (syn Józefa i Katarzyny z Majewskich) i Radom 187/1891; tożsamość z Franciszkiem z Radomia – wiek w aktach 1891, 1905, 1910 i parafia Wsola w akcie zgonu 1936.'
  where dziecko = 'franciszek-kucharski-1865';
update malzenstwo set a = 'franciszek-kucharski-1865' where a = 'franciszek-kucharski-1869';
update dowod set osoba = 'franciszek-kucharski-1865' where osoba = 'franciszek-kucharski-1869';
update dowod set rola = 'urodzony', pewnosc = 'pewne', uzasadnienie = 'Franciszek ur. 24.01.1869 w Wielogórze; ten sam wiek w aktach Radomia 1891, 1905 i 1910.'
  where osoba = 'franciszek-kucharski-1865' and dokument = (select id from dokument where klucz = 'skan:wsola:1869:U:3');
delete from osoba where id = 'franciszek-kucharski-1869';

update osoba set ur_data = '1869-01-24', ur_rok = 1869, ur_okolo = false, ur_miejsce = 'wielogora', ur_miejsce_pewne = true,
  uwagi = 'Nasz przodek. Ur. 24.01.1869 w Wielogórze, parafia Wsola (akt 3/1869), syn Józefa Kucharskiego i Katarzyny z Majewskich. Matka zmarła w 1875 r.; ojciec ożenił się wtedy z Magdaleną Bocheńską, która go wychowała – dlatego akt zgonu z 1936 r. podaje ją jako matkę (zgadza się parafia Wsola; rok 1865 jest błędny). Przyrodni bracia: Józef (1876) i Leon (1878). '
    || 'Służący, potem robotnik w Radomiu. 1) 4.11.1891 ślub w Radomiu (św. Jan 187/1891) z Katarzyną Bujską (Bulską); dzieci wg indeksów: Franciszka (1894), Józef (1903), Adam (zm. 1905), Jan (zm. 1906). Katarzyna zmarła 1.01.1904 (Radom 7/1904). '
    || '2) Waleria z Herników; dzieci: Stanisław (ur. 5.04.1905, akt 415/1905 – ojciec 36 l.), Zofia (1907), Józef (7.10.1910, akt 1422/1910 – ojciec 42 l.), Antoni (1916). Ślubu z Walerią nie znaleziono (nie ma go w skorowidzu ślubów Radomia 1904 ani w Geneteka). Córka Marianna (ur. ok. 1896, ślub 1913 jako córka Franciszka i Walerii) urodziła się w czasie pierwszego małżeństwa – może była córką Katarzyny, a w 1913 r. podano macochę. '
    || 'Zmarł 24.10.1936 w Radomiu przy ul. Mlecznej (akt 584/1936), pochowany na Firleju. Porcje 98–100: najpierw uznano Franciszka z 1869 r. za inną osobę, akt zgonu żony 7/1904 rozstrzygnął, że to ten sam człowiek.'
  where id = 'franciszek-kucharski-1865';

update osoba set ur_rok = 1870, ur_okolo = true, zg_data = '1904-01-01', zg_rok = 1904, zg_miejsce = 'radom',
  uwagi = 'Córka Franciszka Bujskiego (Bulskiego) i Anny z Molgów. Służąca w Radomiu; 4.11.1891 poślubiła Franciszka Kucharskiego (Radom św. Jan 187/1891; 27 l.). W indeksach dzieci zapisana jako „Bulska”. Zmarła 1.01.1904 w Radomiu w wieku 33 lat (akt 7/1904) – wiek z aktów rozbieżny (ur. ok. 1864–1870). Dzieci wg indeksów Geneteki: Franciszka (ur. 9.03.1894), Józef (ur. 4.11.1903 – dwa miesiące przed śmiercią matki), Adam (zm. 2.09.1905), Jan (zm. 21.10.1906).'
  where id = 'katarzyna-kucharska-bujska';

update osoba set ur_rok = 1873, ur_okolo = true,
  uwagi = uwagi || ' Porcja 100: w akcie 415/1905 ma 32 l. (ur. ok. 1873), w 1910 – 30 l.; była drugą żoną Franciszka (pierwsza, Katarzyna z Bulskich, zm. 1.01.1904). Ślub zapewne 1904–1905; w skorowidzu ślubów Radomia 1904 go nie ma.'
  where id = 'waleria-kucharska-hernik';

update osoba set ur_data = '1905-04-05', uwagi = coalesce(uwagi,'') || ' Akt urodzenia Radom św. Jan 415/1905 (skan): ur. 5.04.1905 (23.03 st. st.) o północy; chrzestni Władysław Błaszczyk (?) i Bronisława Pyrka (?).'
  where id = 'stanislaw-kucharski-1905';
update rodzic set pewnosc = 'pewne', uzasadnienie = 'Akt urodzenia Radom 415/1905: ojciec Franciszek Kucharski, 36 l., matka Waleria z Herników.'
  where dziecko = 'stanislaw-kucharski-1905' and rodzic = 'franciszek-kucharski-1865';
update rodzic set pewnosc = 'pewne', uzasadnienie = 'Akt urodzenia Radom 415/1905.'
  where dziecko = 'stanislaw-kucharski-1905' and rodzic = 'waleria-kucharska-hernik';

update osoba set uwagi = uwagi || ' Porcja 100: przybrana matka (macocha) Franciszka ur. 1869 – w akcie zgonu Franciszka z 1936 r. podana jako matka.'
  where id = 'magdalena-kucharska-bochenska';
update osoba set uwagi = replace(uwagi, 'Najpewniej rodzony brat naszego Franciszka.', 'Przyrodni brat naszego Franciszka.')
  where id in ('jozef-kucharski-1876', 'leon-kucharski-1878');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('skan:radom-jan:1904:Z:7', 'katarzyna-kucharska-bujska', 'zmarła', 'pewne', 'Katarzyna Kucharska z Bulskich, córka Franciszka, 33 l.'),
  ('skan:radom-jan:1904:Z:7', 'franciszek-kucharski-1865', 'mąż (owdowiały)', 'pewne', 'Pozostawiła męża Franciszka Kucharskiego.'),
  ('skan:radom-jan:1905:U:415', 'stanislaw-kucharski-1905', 'urodzony', 'pewne', 'Stanisław, ur. 5.04.1905.'),
  ('skan:radom-jan:1905:U:415', 'franciszek-kucharski-1865', 'ojciec', 'pewne', 'Franciszek Kucharski, robotnik, 36 l. (ur. ok. 1869).'),
  ('skan:radom-jan:1905:U:415', 'waleria-kucharska-hernik', 'matka', 'pewne', 'Waleria z Herników, 32 l.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update pytanie set tresc = 'Kiedy i gdzie Franciszek Kucharski (1869–1936) poślubił Walerię Hernik (po 1.01.1904)? Czy Marianna (ur. ok. 1896) była córką Katarzyny z Bulskich?',
  jak_sprawdzic = 'Pierwsza żona Katarzyna z Bulskich zmarła 1.01.1904 (Radom 7/1904); Stanisław urodził się 5.04.1905 z Walerii. Ślubu nie ma w skorowidzu ślubów Radomia 1904 (skan 61–64 jedn. 2930155) ani w Geneteka (S Kucharski Franciszek 1885–1905). Sprawdzić skorowidz ślubów Radomia 1905 (jedn. 2930159) i parafie Walerii (Hernik – skąd?). Marianna: szukać jej urodzenia w Radomiu 1895–1897 (indeks Geneteki U Kucharska Marianna).'
  where id = 74;
