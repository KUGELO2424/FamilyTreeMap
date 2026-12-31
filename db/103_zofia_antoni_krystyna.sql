-- Porcja 103 (31.12.2026): dzieci Franciszka Kucharskiego i Walerii z Herników – akty urodzenia Zofii (Radom św. Jan 989/1907)
-- i Antoniego (Radom św. Jan 476/1916), ze skanów AP Radom; oraz ślad grobu Krystyny Pyzary z Cielniaków w Wierzbicy (Grobonet).

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('skan:radom-jan:1907:U:989', 'akt urodzenia',
   'Akt urodzenia Zofii Kucharskiej, córki Franciszka i Walerii z Herników, Radom św. Jan 989/1907', 1907, '989', 'Radom św. Jan', 'Radom', 'rosyjski',
   '{"spisano":"22 czerwca / 5 lipca 1907, godz. 8 wieczorem, Radom","ojciec":"Franciszek Kucharski, robotnik w Radomiu, 40 l.","swiadkowie":"Jan Wilkowski (?) i Józef Zakrzewski (?), robotnicy z Radomia","urodzona":"dziś [22.06/5.07.1907], godz. 4 rano, Radom","matka":"Waleria z Herników, 33 l.","imie":"Zofia","chrzestni":"Adam Maj (?) i Józefa Durasewicz (?)","margines":"Kucharska Zofia, c. Franciszka i Walerii z d. Hernik, 5 lipca 1907, Radom; pieczątka: Aleksandrowicz (?) z d. Kucharska, zm. w Radomiu 19.09.198? (cyfra niepewna), akt zgonu USC Radom nr 820"}',
   'Działo się w mieście Radomiu 22 czerwca (5 lipca) 1907 r. o 8 wieczorem. Stawił się Franciszek Kucharski, robotnik w Radomiu, lat 40, w obecności Jana Wilkowskiego (?) i Józefa Zakrzewskiego (?), robotników z Radomia, pełnoletnich, i okazał Nam dziecię płci żeńskiej, urodzone w Radomiu dziś o 4 rano z jego prawowitej żony Walerii z Herników, lat 33. Dziecięciu temu na chrzcie świętym, udzielonym dziś przez ks. Kazimierza Kowalewskiego (?), nadano imię Zofia, a chrzestnymi byli Adam Maj (?) i Józefa Durasewicz (?). Akt ten obecnym niepiśmiennym przeczytano i przez Nas podpisano. Ks. Ostrowski (?).',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2930164', '{/skany/radom-jan_1907_U_989.jpg}', '2026-12-31 12:22+01', 'browser',
   'AP Radom 58/156/0/1/102 (duplikat akt urodzonych 1907 t. II, akty 925–1886), skan 29, akt środkowy. Na marginesie pieczątka USC o zgonie – nazwisko po mężu i rok zgonu odczytane niepewnie.'),
  ('skan:radom-jan:1916:U:476', 'akt urodzenia',
   'Akt urodzenia Antoniego Kucharskiego, syna Franciszka i Walerii z Herników, Radom św. Jan 476/1916', 1916, '476', 'Radom św. Jan', 'Radom', 'polski',
   '{"spisano":"9 kwietnia 1916, godz. 9 rano, Radom","ojciec":"Franciszek Kucharski, wyrobnik zamieszkały w Radomiu, zapisany do księgi stałej ludności w gminie Wielogóra, 46 l.","swiadkowie":"Piotr Dzik i Jan Nowak (?), wyrobnicy z Radomia","urodzony":"1 kwietnia 1916, godz. 6 rano, Radom","matka":"Walerya z Herników, „trzydzieści lat” (?)","imie":"Antoni","chrzestni":"Jan Jagowski (?) i Felicja Boryczka (?)","chrzest":"ks. prałat Piotr Górski","margines":"Zmarł 31.12.199? w Radomiu, nr 2849/98 (?)"}',
   'Działo się w Radomiu 9 kwietnia 1916 r. o 9 rano. Stawił się Franciszek Kucharski, wyrobnik zamieszkały w Radomiu, a zapisany do księgi stałej ludności w gminie Wielogóra, lat 46, w obecności Piotra Dzika i Jana Nowaka (?), wyrobników z Radomia, pełnoletnich, i okazał Nam dziecię płci męskiej, urodzone w Radomiu 1 kwietnia tego roku o 6 rano z jego ślubnej żony Waleryi z Herników, lat trzydzieści (?). Dziecięciu temu na chrzcie świętym, dopełnionym przez księdza prałata Piotra Górskiego, nadane zostało imię Antoni, a rodzicami chrzestnymi byli Jan Jagowski (?) i Felicya Boryczka (?). Akt ten stawającym przeczytany, a że pisać nie umieją, przez Nas podpisany. Ks. Piotr Górski.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/26420284', '{/skany/radom-jan_1916_U_476.jpg}', '2026-12-31 12:40+01', 'browser',
   'AP Radom 58/156/0/1/119 (duplikat akt urodzonych 1916), skan 99, prawa strona, akt środkowy. „Gmina Wielogóra” i wiek ojca (46 l. → ur. ok. 1869–70) potwierdzają, że to nasz Franciszek. Wiek matki w akcie (trzydzieści) nie zgadza się z 1907 (33 l.). Dopisek o zgonie – rok niepewny (1998?).'),
  ('grobonet:wierzbica:2881', 'indeks: grobonet',
   'Grobonet – cmentarz parafialny w Wierzbicy: Krystyna Pyzara (wpis 2881)', null, null, 'Wierzbica', 'Wierzbica', 'polski',
   '{"cmentarz":"Cmentarz parafialny w Wierzbicy (Grobonet, idcmproj 1851)","wpis":"Krystyna Pyzara, https://grobonet.com/p/wierzbica/2881/krystyna-pyzara-wierzbica","inni_pyzarowie":"Bronisław, Helena, Jadwiga, Jan, Józef, Józefa, Krzysztof, Leon, Marianna, Sławomir, Stanisław (2), Władysław – Stefana Pyzary na liście nie ma"}',
   null,
   'https://grobonet.com/wyszukiwanie?nazw=Pyzara&wojewodztwo=mazowieckie&cmentarz=Cmentarz%20parafialny%20w%20Wierzbicy&idcmproj=1851', '{}', '2026-12-31 12:15+01', 'browser',
   'Widziana tylko lista wyników wyszukiwarki (imię i nazwisko). Strona grobu z datami zablokowana weryfikacją Cloudflare (403) – nie obchodzono jej. Daty do odczytania ręcznie przez użytkownika.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('skan:radom-jan:1907:U:989', 'zofia-kucharska-1907', 'urodzona', 'pewne', 'Zofia, ur. 5.07.1907 w Radomiu.'),
  ('skan:radom-jan:1907:U:989', 'franciszek-kucharski-1865', 'ojciec', 'pewne', 'Franciszek Kucharski, robotnik w Radomiu, 40 l.'),
  ('skan:radom-jan:1907:U:989', 'waleria-kucharska-hernik', 'matka', 'pewne', 'Waleria z Herników, 33 l.'),
  ('skan:radom-jan:1916:U:476', 'antoni-kucharski-1916', 'urodzony', 'pewne', 'Antoni, ur. 1.04.1916 w Radomiu.'),
  ('skan:radom-jan:1916:U:476', 'franciszek-kucharski-1865', 'ojciec', 'pewne', 'Franciszek Kucharski, 46 l., zapisany w gminie Wielogóra.'),
  ('skan:radom-jan:1916:U:476', 'waleria-kucharska-hernik', 'matka', 'pewne', 'Walerya z Herników.'),
  ('grobonet:wierzbica:2881', 'krystyna-pyzara-cielniak', 'pochowana', 'prawdopodobne', 'Imię i nazwisko po mężu z indeksu ślubu 28/1943 + cmentarz wskazany przez rodzinę (Wierzbica).')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update rodzic set pewnosc = 'pewne', uzasadnienie = 'Akt urodzenia Radom św. Jan 989/1907 (skan).'
  where dziecko = 'zofia-kucharska-1907';
update rodzic set pewnosc = 'pewne', uzasadnienie = 'Akt urodzenia Radom św. Jan 476/1916 (skan): ojciec zapisany w gminie Wielogóra.'
  where dziecko = 'antoni-kucharski-1916';

update osoba set ur_data = '1907-07-05', ur_rok = 1907, ur_okolo = false, ur_miejsce = 'radom', pewnosc = 'pewne',
  uwagi = 'Siostra Józefa. Ur. 5.07.1907 (22.06 st. st.) o 4 rano w Radomiu, córka Franciszka (robotnik, 40 l.) i Walerii z Herników (33 l.); chrzestni Adam Maj (?) i Józefa Durasewicz (?) (Radom św. Jan 989/1907, skan). Pieczątka USC na marginesie: po mężu Aleksandrowicz (?), zm. 19.09.198? w Radomiu (akt USC Radom nr 820) – odczyt niepewny.'
  where id = 'zofia-kucharska-1907';

update osoba set ur_data = '1916-04-01', ur_rok = 1916, ur_okolo = false, ur_miejsce = 'radom', pewnosc = 'pewne',
  uwagi = 'Brat Józefa. Ur. 1.04.1916 o 6 rano w Radomiu, syn Franciszka (wyrobnik, 46 l., zapisany w gminie Wielogóra) i Walerii z Herników; chrzestni Jan Jagowski (?) i Felicja Boryczka (?), chrzcił ks. prałat Piotr Górski (Radom św. Jan 476/1916, skan). Dopisek na marginesie: zm. 31.12.199? w Radomiu (nr 2849/98?) – rok niepewny.'
  where id = 'antoni-kucharski-1916';

update osoba set
  uwagi = uwagi || ' Porcja 103: na liście wyników Grobonetu dla cmentarza parafialnego w Wierzbicy jest „Krystyna Pyzara” (wpis 2881) – zgadza się z relacją rodziny; dat nie odczytano (strona grobu za weryfikacją Cloudflare).'
  where id = 'krystyna-pyzara-cielniak';

update osoba set
  uwagi = uwagi || ' Porcja 103: cmentarz parafialny w Przysusze ma bazę tylko w eCemetery (blokada Cloudflare 403) – nie przeszukiwano. Urodzenia Wierzbicy po 1926 r. nie są zindeksowane w Genetece.'
  where id = 'henryk-cielniak';
