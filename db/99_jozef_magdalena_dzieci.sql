-- Porcja 99 (31.12.2026): dzieci Józefa Kucharskiego z Wielogóry i Magdaleny z Bocheńskich – Józef (Wsola 31/1876) i Leon (Wsola 22/1878).
-- Skorowidze 1876–1878 nie mają Franciszka; nasz Franciszek (syn Józefa i Magdaleny wg aktu zgonu 1936) pozostaje bez aktu urodzenia.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('skan:wsola:1876:U:31', 'akt urodzenia',
   'Akt urodzenia Józefa Kucharskiego, syna Józefa i Magdaleny z Bocheńskich, Wielogóra, Wsola 31/1876', 1876, '31', 'Wsola', 'Wielogóra', 'rosyjski',
   '{"spisano":"29 marca / 10 kwietnia 1876, godz. 1 po południu, Wsola","ojciec":"Józef Kucharski, włościanin w Wielogórze, 35 l.","swiadkowie":"Mikołaj Wiśniewski, 21 l., i Walenty Mazurek, 40 l., włościanie z Wielogóry","urodzony":"26 marca / 7 kwietnia 1876, godz. 5 po południu, Wielogóra","matka":"Magdalena z Bocheńskich, 22 l.","imie":"Józef","chrzestni":"Mikołaj Wiśniewski i Franciszka Mazurek (?)"}',
   'Działo się we wsi Wsola 29 marca / 10 kwietnia 1876 r. o 1 po południu. Stawił się Józef Kucharski, włościanin w Wielogórze zamieszkały, lat 35, w obecności Mikołaja Wiśniewskiego, lat 21, i Walentego Mazurka, lat 40, włościan w Wielogórze zamieszkałych, i okazał Nam dziecię płci męskiej, oświadczając, że urodziło się w Wielogórze 26 marca / 7 kwietnia bieżącego roku o 5 wieczorem z jego prawowitej żony Magdaleny z Bocheńskich, lat 22. Dziecięciu temu na chrzcie świętym nadano imię Józef, a chrzestnymi byli wspomniany Mikołaj Wiśniewski i Franciszka Mazurek (?). Akt ten oświadczającemu i świadkom przeczytany, z powodu ich niepiśmienności przez Nas tylko podpisany. Ks. Piotr Mazewski, administrator parafii Wsola.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2932816', '{/skany/wsola_1876_U_31.jpg}', '2026-12-31 12:40+01', 'browser',
   'AP Radom, akta stanu cywilnego parafii Wsola, rocznik 1876 (jedn. 2932816), skan 11, lewa strona u góry. Skorowidz urodzeń 1876 (skan 27): „Kucharski Józef 31”.'),
  ('skan:wsola:1878:U:22', 'akt urodzenia',
   'Akt urodzenia Leona Kucharskiego, syna Józefa i Magdaleny z Bocheńskich, Wielogóra, Wsola 22/1878', 1878, '22', 'Wsola', 'Wielogóra', 'rosyjski',
   '{"spisano":"19/31 marca 1878, godz. 2 po południu, Wsola","ojciec":"Józef Kucharski, włościanin w Wielogórze, 40 l.","swiadkowie":"Jan Kucharski, 33 l., i Wojciech Magdzik, 55 l., włościanie z Wielogóry","urodzony":"17/29 marca 1878, godz. 8 rano, Wielogóra","matka":"Magdalena z Bocheńskich, 24 l.","imie":"Leon","chrzestni":"Jan Kucharski i Józefa Szlagowska (?)"}',
   'Działo się we wsi Wsola 19/31 marca 1878 r. o 2 po południu. Stawił się Józef Kucharski, włościanin w Wielogórze zamieszkały, lat 40, w obecności Jana Kucharskiego, lat 33, i Wojciecha Magdzika, lat 55, włościan w Wielogórze zamieszkałych, i okazał Nam dziecię płci męskiej, oświadczając, że urodziło się w Wielogórze 17/29 marca bieżącego roku o 8 rano z jego prawowitej żony Magdaleny z Bocheńskich, lat 24. Dziecięciu temu na chrzcie świętym nadano imię Leon, a chrzestnymi byli wspomniany Jan Kucharski i Józefa Szlagowska (?). Akt ten oświadczającemu i świadkom przeczytany, z powodu ich niepiśmienności przez Nas tylko podpisany. Administrator parafii Wsola, ks. Piotr Mazewski.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2932818', '{/skany/wsola_1878_U_22.jpg}', '2026-12-31 12:45+01', 'browser',
   'AP Radom, akta stanu cywilnego parafii Wsola, rocznik 1878 (jedn. 2932818), skan 8, prawa strona na dole. Skorowidz urodzeń 1878 (skan 24): „Kucharski Leon 22”. Świadek Jan Kucharski (33 l.) to może brat Józefa – w bazie jest Jan z Wielogóry ur. 1842, wiek się nie zgadza, więc bez powiązania.');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, ur_data, ur_rok, ur_okolo, ur_miejsce, zyje, rod, pewnosc, uwagi) values
  ('jozef-kucharski-1876', 'Józef', 'Kucharski', null, 'M', '1876-04-07', 1876, false, 'wielogora', false, '{kucharski}', 'pewne',
   'Syn Józefa Kucharskiego i Magdaleny z Bocheńskich, ur. 7.04.1876 (26.03 st. st.) w Wielogórze (Wsola 31/1876). Najpewniej rodzony brat naszego Franciszka. Dalsze losy nieznane.'),
  ('leon-kucharski-1878', 'Leon', 'Kucharski', null, 'M', '1878-03-29', 1878, false, 'wielogora', false, '{kucharski}', 'pewne',
   'Syn Józefa Kucharskiego i Magdaleny z Bocheńskich, ur. 29.03.1878 (17.03 st. st.) w Wielogórze (Wsola 22/1878). Najpewniej rodzony brat naszego Franciszka. Dalsze losy nieznane.');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('jozef-kucharski-1876', 'jozef-kucharski-ojciec-franciszka', 'pewne', 'Wsola 31/1876: ojciec Józef Kucharski z Wielogóry, matka Magdalena z Bocheńskich.'),
  ('jozef-kucharski-1876', 'magdalena-kucharska-bochenska', 'pewne', 'Wsola 31/1876.'),
  ('leon-kucharski-1878', 'jozef-kucharski-ojciec-franciszka', 'pewne', 'Wsola 22/1878: ojciec Józef Kucharski z Wielogóry, matka Magdalena z Bocheńskich.'),
  ('leon-kucharski-1878', 'magdalena-kucharska-bochenska', 'pewne', 'Wsola 22/1878.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('skan:wsola:1876:U:31', 'jozef-kucharski-1876', 'urodzony', 'pewne', 'Józef, ur. 7.04.1876 w Wielogórze.'),
  ('skan:wsola:1876:U:31', 'jozef-kucharski-ojciec-franciszka', 'ojciec', 'pewne', 'Józef Kucharski, włościanin w Wielogórze, 35 l.'),
  ('skan:wsola:1876:U:31', 'magdalena-kucharska-bochenska', 'matka', 'pewne', 'Magdalena z Bocheńskich, 22 l.'),
  ('skan:wsola:1878:U:22', 'leon-kucharski-1878', 'urodzony', 'pewne', 'Leon, ur. 29.03.1878 w Wielogórze.'),
  ('skan:wsola:1878:U:22', 'jozef-kucharski-ojciec-franciszka', 'ojciec', 'pewne', 'Józef Kucharski, włościanin w Wielogórze, 40 l.'),
  ('skan:wsola:1878:U:22', 'magdalena-kucharska-bochenska', 'matka', 'pewne', 'Magdalena z Bocheńskich, 24 l.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 99: z Józefem miała synów Józefa (ur. 7.04.1876, Wsola 31/1876) i Leona (ur. 29.03.1878, Wsola 22/1878). Wiek w aktach (22 l. w 1876, 24 l. w 1878) potwierdza ur. ok. 1853–1854.'
  where id = 'magdalena-kucharska-bochenska';
update osoba set uwagi = uwagi || ' Porcja 99: z drugą żoną Magdaleną synowie Józef (1876) i Leon (1878); w skorowidzach urodzeń Wsoli 1876–1878 nie ma Franciszka. Roczniki 1879–1893 są bez skanów w Szukajwarchiwach.'
  where id = 'franciszek-kucharski-1865';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 99: Wsola – Kucharscy w skorowidzach urodzeń 1876–1878 to tylko Józef (31/1876), Józefa (42/1876), Andrzej (70/1876) i Leon (22/1878); w latach 1862–1872 (Geneteka) jedyny Franciszek to ten z 1869 r. Lat 1879–1894 Wsoli nie ma ani w Szukajwarchiwach, ani w Metrykach PTG (id739: przerwa 1878 → 1895). Uwaga: wiek naszego Franciszka (ur. ok. 1865–1868 wg aktów z 1910 i 1936) nie pasuje do urodzenia po ślubie Józefa z Magdaleną (1875). Druga możliwość: Franciszek urodził się gdzie indziej, a w akcie zgonu z 1936 r. podano Magdalenę, bo ona go wychowała (macocha) – wtedy jego ojcem mógłby być inny Józef. Sprawdzić księgi okolicznych parafii (Jedlińsk, Jankowice, Radom) ok. 1863–1869.'
  where id = 74;
