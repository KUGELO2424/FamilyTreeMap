-- Porcja 96 (31.12.2026): zgony Kucharskich w parafii Wsola 1839–1862 (pytanie 72).
-- Przejrzane skorowidze zgonów w duplikatach Wsoli (AP Radom 58/174/0/1/9–32, jedn. 2932780–2932803), litera K.
-- Skany pobrane z Szukajwarchiwów (podpis drzewo-genealogia/1.0, przerwa ≥ 20 s). Szczegóły i lista wpisów:
-- badania/skany/1839-1862-wsola-zgony-kucharscy.md.
--
-- Wynik: Petronella Kucharska, wdowa po Piotrze, zmarła w Wielogórze 12.04.1857 (akt 12/1857).
-- Piotra nie znaleziono w skorowidzach 1839–1857 – zmarł przed kwietniem 1857, prawdopodobnie poza parafią
-- albo w roku, którego skorowidz nie został sprawdzony dokładnie (1846, 1854).

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('skan:wsola:1857:Z:12', 'akt zgonu',
   'Akt zgonu Petronelli Kucharskiej, wdowy po Piotrze, Wsola 12/1857 (Wielogóra)', 1857, '12', 'Wsola', 'Wielogóra', 'polski',
   '{"spisano":"14 kwietnia 1857, godz. 9 rano, Wsola","zmarla":"Petronella Kucharska, wdowa po Piotrze Kucharskim, córka niewiadomych z nazwiska i imion rodziców, lat 54","zgon":"12 kwietnia 1857, godz. 4 wieczorem, Wielogóra","stawajacy":"Michał Serafin, lat 53, i Antoni Kucharski, lat 35 (?), obydwaj włościanie we wsi Wielogóra zamieszkali","ksiadz":"ks. Franciszek Brzozowski"}',
   'Działo się we wsi Wsola 14 kwietnia 1857 r. o 9 rano. Stawili się Michał Serafin, lat 53, i Antoni Kucharski, lat 35 (?), obydwaj włościanie we wsi Wielogórze zamieszkali, i oświadczyli, że dnia 12 kwietnia roku bieżącego o godzinie czwartej wieczorem umarła w Wielogórze Petronella Kucharska, wdowa po Piotrze Kucharskim, córka niewiadomych z nazwiska i imion rodziców, przeżywszy lat 54. Po przekonaniu się naocznie o zejściu Kucharskiej akt ten stawającym przeczytany, przez nas tylko podpisany, gdyż stawający pisać nie umieją. Ks. Franciszek Brzozowski.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2932798', '{/skany/wsola_1857_Z_12.jpg}', '2026-12-31 10:29+01', 'browser',
   'AP Radom 58/174/0/1/27 (duplikat Wsola 1857), skan 28 z 34, lewa strona (s. 60), u góry. Skorowidz zgonów 1857 (skan 31): „12 – Kucharska Petronela – s. 60”. Wiek Antoniego odczytany niepewnie (koniec wiersza). Rodzice „niewiadomi” – stawający ich nie znali; z aktu ślubu 9/1826 wiadomo, że to Maciej i Jadwiga Struszkowie. Wiek 54 daje ur. ok. 1803, a akt ślubu (18 lat w 1826) ok. 1808 – rozbieżność typowa dla zgłoszeń sąsiadów.'),
  ('skan:wsola:1853:Z:46', 'akt zgonu',
   'Akt zgonu Maryanny Kucharskiej, żony Wojciecha, Wsola 46/1853 (Wielogóra)', 1853, '46', 'Wsola', 'Wielogóra', 'polski',
   '{"spisano":"23 listopada 1853, Wsola","zmarla":"Maryanna Kucharska, lat 24, żona Wojciecha Kucharskiego","zgon":"23 listopada 1853, godz. 11 rano, Wielogóra","pozostawila":"męża Wojciecha i córkę Teresę","stawajacy":"Stanisław Struszka, lat 2x, i Michał Serafin, lat 49, gospodarze rolni w Wielogórze","ksiadz":"ks. Franciszek Brzozowski"}',
   'Działo się we Wsoli 23 listopada 1853 r. Stawili się Stanisław Struszka, lat 2x, i Michał Serafin, lat 49, gospodarze w Wielogórze, i oświadczyli, że dziś o godzinie jedenastej rano umarła w Wielogórze Maryanna Kucharska, lat 24, pozostawiwszy męża Wojciecha i córkę Teresę. Stawający pisać nie umieją. Ks. Franciszek Brzozowski.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2932794', '{/skany/wsola_1853_Z_46.jpg}', '2026-12-31 08:40+01', 'browser',
   'AP Radom 58/174/0/1/23 (duplikat Wsola 1853), skan 32 z 35. Rodzice zmarłej w akcie nieczytelni/nie podani. Świadek Stanisław Struszka – z rodziny Petronelli (Struszka/Stróżek); Michał Serafin świadczy też przy zgonie Petronelli 1857. Wojciech Kucharski z Wielogóry (ur. ok. 1827–1830?) to kandydat na syna Piotra i Petronelli – niepotwierdzone (pytanie 73).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('skan:wsola:1857:Z:12', 'petronella-kucharska-strozek', 'zmarła', 'pewne', 'Petronella Kucharska z Wielogóry, wdowa po Piotrze Kucharskim, 54 l. – imię, nazwisko, wieś i mąż zgodne z aktami 9/1826, 42/1839 i 12/1862.'),
  ('skan:wsola:1857:Z:12', 'piotr-kucharski-wielogora', 'mąż zmarłej (zmarły)', 'pewne', '„wdowa po Piotrze Kucharskim” – Piotr nie żył już 12.04.1857.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set zg_data = '1857-04-12', zg_rok = 1857, zg_miejsce = 'wielogora',
  uwagi = uwagi || ' Porcja 96: zmarła 12.04.1857 o 4 wieczorem w Wielogórze jako wdowa po Piotrze, „przeżywszy lat 54” (Wsola 12/1857); zgłosili Michał Serafin i Antoni Kucharski.'
where id = 'petronella-kucharska-strozek';

update osoba set zg_rok = 1856, zg_okolo = true,
  uwagi = uwagi || ' Porcja 96: zmarł przed 12.04.1857 – Petronella była wtedy wdową (Wsola 12/1857). W skorowidzach zgonów Wsoli 1839–1857 go nie ma (1846 i 1854 przejrzane tylko pobieżnie); rok zgonu „ok. 1856” to tylko górna granica.'
where id = 'piotr-kucharski-wielogora';

update pytanie set wynik = 'Porcja 96: Petronella zmarła 12.04.1857 w Wielogórze, wdowa (Wsola 12/1857). Piotr zmarł przed tą datą; w skorowidzach zgonów Wsoli 1839–1862 go nie ma (do dopatrzenia skorowidze 1846 i 1854). Antoni Kucharski (35 l. w 1857, 40 l. w 1862) zgłaszał zgon Petronelli – urodzony ok. 1822, więc przed ślubem Piotra (1826): raczej nie syn, może brat lub bratanek Piotra.',
  jak_sprawdzic = jak_sprawdzic || ' Porcja 96: przejrzane skorowidze 1839–1862 (poza 1846). Zostaje: skorowidz 1846 (jedn. 2932787, skan 31), dokładny odczyt 1854 (jedn. 2932795, skan 31), zgony w parafiach sąsiednich (Jedlińsk, Kowala).'
where id = 72;

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (73, 'piotr-kucharski-wielogora', 'Czy Wojciech Kucharski z Wielogóry (żona Maryanna zm. 1853, córka Teresa) i Antoni Kucharski (ok. 1822, żona Józefa z Sałatów) to rodzina Piotra i Petronelli?',
   'Akt zgonu 46/1853 (Maryanna, 24 l., mąż Wojciech, córka Teresa, świadek Stanisław Struszka). Szukać ślubu Wojciecha Kucharskiego w Wsoli ok. 1848–1852 (rodzice pana młodego) i urodzeń dzieci Piotra 1826–1839 w duplikatach Wsoli (jedn. 2932775–2932780). Antoni: urodzenie ok. 1821–1822 (duplikat 1810–1822, jedn. 2932772) i ślub z Józefą Sałat.', 3, 'otwarte');
