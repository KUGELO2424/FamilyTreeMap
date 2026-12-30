-- Porcja 94 (30.12.2026, 22:50–23:05): Kucharscy w parafii Wsola (AP Radom, zespół 58/174 „USC Parafii Rzymskokatolickiej Wsola”).
-- Prośba właściciela (30.12.2026): „Spróbuj znaleźć jak najwięcej informacji od strony Ryszarda Kucharskiego, jego rodziców
--   i idź jak najgłębiej w nazwisko Kucharski”.
-- Szukajwarchiwach: skorowidze urodzeń duplikatów Wsoli 1864–1869 przejrzane w przeglądarce; skany pobrane skryptem
--   pobierz.mjs (podpis drzewo-genealogia/1.0, przerwa 30–60 s). Do repo trafiły tylko dwa skany z aktami Kucharskich.
-- Szczegóły i odczyty: badania/skany/1863-1870-wsola-kucharscy.md.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('skan:wsola:1869:U:3', 'akt urodzenia',
   'Akt urodzenia Franciszka Kucharskiego, Wsola 3/1869 (Wielogóra) – kandydat na Franciszka zm. 1936', 1869, '3', 'Wsola', 'Wielogóra', 'rosyjski',
   '{"margines":"№ 3, Wielogóra, Franciszek, syn Józefa i Katarzyny z Majewskich, ur. 12/24 stycznia","spisano":"14/26 stycznia 1869, godz. 1 po południu, wieś Wsola","ojciec":"Józef Kucharski, chłop zamieszkały we wsi Wielogóra, 30 lat","matka":"Katarzyna z Majewskich, 27 lat","urodzony":"12/24 stycznia 1869, godz. 1 po południu (?), Wielogóra","swiadkowie":"Ludwik Wiśniewski, 30 lat, i Mateusz (?) Mazurkiewicz, 38 lat, chłopi z Wielogóry","chrzestni":"Ludwik Wiśniewski i Marianna Mazurkiewiczowa","ksiadz":"ks. Franciszek Brzozowski"}',
   'Działo się we wsi Wsola 14/26 stycznia 1869 r. Stawił się Józef Kucharski, chłop z Wielogóry, lat 30, w obecności świadków Ludwika Wiśniewskiego, lat 30, i Mazurkiewicza, lat 38, chłopów z tejże wsi, i okazał dziecię płci męskiej, urodzone w Wielogórze 12/24 stycznia br. z jego żony Katarzyny z Majewskich, lat 27. Na chrzcie nadano mu imię Franciszek; chrzestnymi byli Ludwik Wiśniewski i Marianna Mazurkiewiczowa. Akt przeczytano; stawający i świadkowie pisać nie umieją. Ks. Franciszek Brzozowski.',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2932810', '{/skany/wsola_1869_U_3.jpg}', '2026-12-30 23:01+01', 'browser',
   'AP Radom 58/174/0/1/39 (duplikat Wsola 1869–1870), skan 3, prawa strona, ostatni akt na karcie 1. W skorowidzu urodzeń 1869 (skan 22): „3 – Kucharski Franciszek – karta 1”. Brak adnotacji o ślubie na marginesie. Odczyt cyrylicy miejscami niepewny (imię drugiego świadka).'),
  ('skan:wsola:1866:U:74', 'akt urodzenia',
   'Akt urodzenia Maryanny Kucharskiej, Wsola 74/1866 (Wielogóra) – córka Józefa i Katarzyny z Majewskich', 1866, '74', 'Wsola', 'Wielogóra', 'polski',
   '{"spisano":"19 sierpnia 1866, godz. 1 po południu, wieś Wsola","ojciec":"Józef Kucharski, gospodarz rolny we wsi Wielogóra, 27 lat","matka":"Katarzyna z Majewskich, 25 lat","urodzona":"15 sierpnia 1866, godz. 11 wieczorem, Wielogóra","swiadkowie":"Ludwik Wiśniewski, 26 lat, i Wojciech Magdzik, 45 lat, gospodarze rolni z Wielogóry","chrzestni":"Ludwik Wiśniewski i Maryanna Wiśniewska z Wielogóry"}',
   null,
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/2932807', '{/skany/wsola_1866_U_74.jpg}', '2026-12-30 22:55+01', 'browser',
   'AP Radom 58/174/0/1/36 (duplikat Wsola 1866), skan 15, prawa strona, dół. Ta sama para co w akcie 3/1869 i ten sam chrzestny Ludwik Wiśniewski – jeśli Franciszek 1869 to nasz Franciszek, Maryanna była jego starszą siostrą. Niepowiązana z osobą w drzewie.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('skan:wsola:1869:U:3', 'franciszek-kucharski-1865', 'kandydat – urodzony', 'niepewne',
   'Zgadza się imię, imię ojca (Józef), parafia Wsola i gmina (Wielogóra – akt zgonu 584/1936 podaje Wsolę) oraz wiek: w 1910 r. „42 lata” daje ok. 1868. Nie zgadza się matka: akt zgonu z 1936 r. podaje Magdalenę z Bocheńskich, tu jest Katarzyna z Majewskich. Dane rodziców w akcie zgonu podał syn, 70 lat po urodzeniu – możliwa pomyłka albo macocha. W skorowidzach urodzeń Wsoli 1864–1868 Franciszka Kucharskiego nie ma.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

-- Akt zgonu 584/1936: odczyt „Wsola” i „Zakrzew” potwierdzony na pełnym skanie (porcja 93).
update dokument set
  tresc = jsonb_set(tresc, '{zmarly}', '"Franciszek Kucharski, ur. 1865 w parafii Wsola, przynależny do gminy Zakrzew"'),
  tlumaczenie = replace(replace(tlumaczenie, 'Wsola (?)', 'Wsola'), 'Zakrzew (?)', 'Zakrzew'),
  uwagi = coalesce(uwagi, '') || ' 30.12.2026 (porcja 94): odczyt „urodzony w parafji Wsola w tysiąc osiemset sześćdziesiątym piątym roku, przynależny do gminy Zakrzew” sprawdzony na pełnym skanie.'
where klucz = 'skan:radom-jan:1936:Z:584';

update osoba set uwagi = replace(uwagi, 'w parafii Wsola (?)', 'w parafii Wsola')
  || ' 30.12.2026 (porcja 94): w skorowidzach urodzeń Wsoli 1864, 1865, 1866, 1867 i 1868 Franciszka Kucharskiego nie ma. Jest w 1869: akt 3/1869, ur. 24.01.1869 w Wielogórze, syn Józefa Kucharskiego (30 l.) i Katarzyny z Majewskich (27 l.) – kandydat (zgadza się ojciec, parafia i wiek z 1910 r.; nie zgadza się matka).'
where id = 'franciszek-kucharski-1865';

update osoba set uwagi = uwagi || ' Kandydat (porcja 94, niepewne): Józef Kucharski, chłop z Wielogóry (parafia Wsola), ur. ok. 1838–1839, żona Katarzyna z Majewskich; dzieci Maryanna (Wsola 74/1866) i Franciszek (Wsola 3/1869). W tej samej wsi w 1866 r. Antoni Kucharski, 45 l., z żoną Józefą z Sałatów (córka Katarzyna, 99/1866).'
where id = 'jozef-kucharski-ojciec-franciszka';

update osoba set uwagi = uwagi || ' Bocheńscy żyli w parafii Wsola: ślub Andrzeja Gołębiaka z Karoliną Bocheńską (6/1863) i Bartłomieja Ostrowskiego z Anielą Bocheńską (20/1865). Ślubu Kucharskiego z Bocheńską w skorowidzach Wsoli 1863–1865 i 1870 brak.'
where id = 'magdalena-kucharska-bochenska';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 94: Wsola potwierdzona na skanie 584/1936. Skorowidze urodzeń Wsoli 1864–1868 – bez Franciszka Kucharskiego; 1869 – akt 3 (ur. 24.01.1869, Wielogóra, syn Józefa i Katarzyny z Majewskich) – kandydat, matka niezgodna z aktem zgonu. Rozstrzygnie akt ślubu Franciszka z Walerią (podaje matkę i wiek pana młodego).'
where id = 60;

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (71, 'jozef-kucharski-ojciec-franciszka', 'Czy Józef Kucharski z Wielogóry (żona Katarzyna z Majewskich, syn Franciszek ur. 1869) to ojciec Franciszka zm. 1936 i kim była Magdalena z Bocheńskich?',
   'Akt ślubu Józefa z Katarzyną Majewską (ok. 1862–1865): w skorowidzach ślubów Wsoli 1863, 1864 i 1865 go nie ma – szukać w parafii panny młodej (Jedlińsk, Radom, Zakrzew, Kowala). Ten akt poda rodziców Józefa. Sprawdzić też zgon Katarzyny Kucharskiej i ewentualny drugi ślub Józefa z Magdaleną Bocheńską w Wsoli 1869–1877 (skany duplikatów do 1877, potem dopiero 1894–1895 i od 1911). Lata 1878–1893 Wsoli są bez skanów w Szukajwarchiwach.', 2, 'otwarte');
