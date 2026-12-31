-- Porcja 101 (31.12.2026): Marianna Kucharska (po mężu Kundys) – córka Franciszka i Katarzyny z Bulskich, Radom św. Jan 703/1896.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('skan:radom-jan:1896:U:703', 'akt urodzenia',
   'Akt urodzenia Marianny Kucharskiej, córki Franciszka i Katarzyny z Bulskich, Nowy Świat, Radom św. Jan 703/1896', 1896, '703', 'Radom św. Jan', 'Nowy Świat (Radom)', 'rosyjski',
   '{"spisano":"14/26 czerwca 1896, godz. 8 wieczorem, Radom","ojciec":"Franciszek Kucharski, robotnik z Nowego Światu, 27 l.","swiadkowie":"Jan Marcinek (?) i Jan Wiązło (?), robotnicy z Radomia","urodzona":"wczoraj [13/25 czerwca 1896], godz. 7 wieczorem, Nowy Świat","matka":"Katarzyna z Balskich (= Bulskich, Bujskich), 28 l.","imie":"Marianna","chrzestni":"Jan Marcinek (?) i Zofia Wiązło (?)"}',
   'Działo się w Radomiu 14/26 czerwca 1896 r. o 8 wieczorem. Stawił się Franciszek Kucharski, robotnik z Nowego Światu, lat 27, w obecności Jana Marcinka (?) i Jana Wiązły (?), robotników z Radomia, pełnoletnich, i okazał Nam dziecię płci żeńskiej, urodzone na Nowym Świecie wczoraj o 7 wieczorem z jego prawowitej żony Katarzyny z Balskich, lat 28. Dziecięciu temu na chrzcie świętym udzielonym dziś przez wikariusza (?) nadano imię Marianna, a chrzestnymi byli Jan Marcinek (?) i Zofia Wiązło (?). Akt ten obecnym niepiśmiennym przeczytano i przez Nas podpisano. Ks. Adamski (?).',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2930139', '{/skany/radom-jan_1896_U_703.jpg}', '2026-12-31 13:45+01', 'browser',
   'AP Radom 58/156/0/1/77 (duplikat akt urodzonych, zaślubionych i zmarłych 1896), skan 130, prawa strona u góry. Indeks Geneteki: U 703/1896, Maryanna, Franciszek i Katarzyna „Balska”, Nowy Świat. Ojciec 27 l. → ur. ok. 1869 (zgodnie z Wsolą 3/1869).');

update rodzic set rodzic = 'katarzyna-kucharska-bujska',
  uzasadnienie = 'Akt urodzenia Radom 703/1896: córka Franciszka i Katarzyny z Balskich. Akt ślubu 115/1913 podaje Walerię z Herników – to macocha (druga żona ojca od ok. 1904).'
  where dziecko = 'marianna-kundys-kucharska' and rodzic = 'waleria-kucharska-hernik';
update rodzic set uzasadnienie = 'Akty Radom 703/1896 (urodzenie) i 115/1913 (ślub).'
  where dziecko = 'marianna-kundys-kucharska' and rodzic = 'franciszek-kucharski-1865';

update osoba set ur_data = '1896-06-25', ur_rok = 1896, ur_okolo = false, ur_miejsce = 'radom',
  uwagi = 'Córka Franciszka Kucharskiego i Katarzyny z Bulskich (Balskich), ur. 25.06.1896 (13.06 st. st.) na Nowym Świecie w Radomiu (Radom św. Jan 703/1896, skan). Matka zmarła 1.01.1904; w akcie ślubu z 1913 r. jako matkę podano macochę Walerię z Herników. Ślub z Adamem Kundysem z Trablic: Radom św. Jan 115/1913 (skan), wtedy 17 l.'
  where id = 'marianna-kundys-kucharska';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('skan:radom-jan:1896:U:703', 'marianna-kundys-kucharska', 'urodzona', 'pewne', 'Marianna, ur. 25.06.1896 na Nowym Świecie; ten sam wiek co w akcie ślubu 1913 (17 l.).'),
  ('skan:radom-jan:1896:U:703', 'franciszek-kucharski-1865', 'ojciec', 'pewne', 'Franciszek Kucharski, robotnik z Nowego Światu, 27 l.'),
  ('skan:radom-jan:1896:U:703', 'katarzyna-kucharska-bujska', 'matka', 'pewne', 'Katarzyna z Balskich, 28 l.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = replace(uwagi, 'Córka Marianna (ur. ok. 1896, ślub 1913 jako córka Franciszka i Walerii) urodziła się w czasie pierwszego małżeństwa – może była córką Katarzyny, a w 1913 r. podano macochę.', 'Córka Marianna (ur. 25.06.1896, akt 703/1896) była córką Katarzyny; w akcie ślubu 1913 podano macochę Walerię.')
  where id = 'franciszek-kucharski-1865';
update pytanie set tresc = 'Kiedy i gdzie Franciszek Kucharski (1869–1936) poślubił Walerię Hernik (po 1.01.1904, przed 5.04.1905)?',
  jak_sprawdzic = replace(jak_sprawdzic, ' Marianna: szukać jej urodzenia w Radomiu 1895–1897 (indeks Geneteki U Kucharska Marianna).', ' Marianna – rozwiązane: córka Katarzyny (Radom 703/1896).')
  where id = 74;
