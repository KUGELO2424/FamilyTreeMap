-- Porcja 78 (30.12.2026): Biblioteka Kórnicka PAN, katalog online (platforma.bk.pan.pl), hasło „Tukalski” – 38 rekordów.
-- Pytanie 44 zakładało, że BK 13556 to wspomnienia o Nienkowiczach i Mutwicy. To jednak 7 kart wypisów o Mateuszu.
-- Przy okazji: katalog starodruków BK przypisuje Mateuszowi wydanie Dyaryusza sejmu 1784 (za Estreicherem XV, 430).

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('bkpan:katalog:tukalski', 'katalog biblioteczny',
   'Biblioteka Kórnicka PAN – opisy katalogowe rękopisów Hieronima Tukalskiego-Nielubowicza i starodruków sejmu grodzieńskiego 1784 (platforma.bk.pan.pl, hasło „Tukalski”)',
   2026, null, null, 'Kórnik', 'polski',
   '{"rekord_13556":{"url":"https://platforma.bk.pan.pl/pl/search_results/210201","sygnatura":"BK 13556","autor":"Tukalski-Nielubowicz Hieronim (1902-1972)","tytul":"Mateusz Tukalski-Nielubowicz.","czas":"1970 ok.","opis":"7 k. 30x21 cm, poszyt, pol.","zawartosc":"Wypisy ze źródeł i literatury dotyczące osoby M. Tukalskiego Nielubowicza, sekretarza skarbu litewskiego.","hasla":["Tukalski-Nielubowicz, Mateusz 1733-1796","Genealogia Tukalscy-Nielubowiczowie 20 w. Polska"],"skan":"brak"},
     "starodruki":[
       "Dyaryusz seymu […] grodzienskiego […] MDCCLXXXIV, Warszawa, Druk. Schol. Piarum 1785, [4],557,[19] s., tabl. 5, 2° – Estreicher XV,430 – „Wydał M. Tukalski Nielubowicz” (rekordy 1251553 i 1251552, sygn. 32244)",
       "to samo, [2],557,[11] s., sygn. 41617, proweniencja: Meger Hermann von Zurich (rekord 1251554)",
       "Konstytucye seymu […] grodzieńskiego […] 1784, Grodno, Druk. J. Kr. M. 1784, [2],36,[4] s. – „[podp.] Mateusz Tukalski Nielubowicz” – Estreicher XX,65 (sygn. 38796 i 37601)"],
     "rekopisy_hieronima_nowe":[
       "BK 11924 „Obroną pokoju jest wojna” 1961–1968, 165 k. („Pół wieku wspomnień”, cz. 4, t. VIII)",
       "BK 11925 „Pół wieku wspomnień […]. Jestem katolikiem” 1961–1967, 166 k., 5 fot. (cz. 4, t. IX): bp Zygmunt Łoziński, RGO w Radomiu, kronika parafii św. Teresy w Radomiu 1939–1945",
       "BK 11927 „Pod znakiem patelni” 1972, 137 k.: przetwory domowe, Wigilia i Wielkanoc na Polesiu, kuligi, kuchnie ludowe PolKO",
       "BK 11929 „Wspomnienia myśliwskie z Pińszczyzny” 1972, 97 k., 2 fot.: m.in. gajowi Konstanty i Wasyl Fiedieczko z maj. Wiesznia, pracownicy maj. Mutwica",
       "BK 11930 „Prosta droga. Biografia Tadeusza Dołęgi-Kamieńskiego” 1965–1966; BK 11932 i BK 14058 listy Dołęgi-Kamieńskiego z Kanady do Hieronima i Marii 1952–1968",
       "BK 13552 „Malwa. Szkic powieściowy”, Garbatka 1968, 97 k. – powieść „osnuta w znacznej części na autentycznych losach stryjecznej siostry autora”, od początku XX w. po czasy powojenne",
       "BK 13553/1 „Od powstania styczniowego 1863 do powstania warszawskiego 1944 – Życie Marii Rodziewiczówny”, 266 k. (list Rodziewiczówny z 1920 i fot. z 1919); BK 13553/2 dokumentacja rekonstrukcji „Chaty leśnych ludzi”",
       "BK 13554/1–6 „Panicz Włodzio”, 1973–1974, 6 części (169+257+88+91+54+124 k.): „Horowacha”, „Dublany”, „Poczapów”, „Droga do Poczapowa prowadzi przez Kijów – Paryż – Warszawę”, „Po wojnie”, „Druga wojna światowa i po drugiej wojnie światowej” – „powieść osnuta na podstawie autentycznych wydarzeń od początku 20 wieku po II wojnę światową”",
       "BK 13555 „Zygmunt Bolesław Zieliński wielki żołnierz Legionów” 1971; BK 13557 „Historia 72 Pułku Piechoty” 1972, 112 k.",
       "BK 13558/1–2 „Kronika Korporacji Kujawja” (PWSGW w Cieszynie, lata 20.); BK 13559 „Świat własny” (wiersze) 1953",
       "BK 13560 „Wacyn” 1967, 81 k.: historia Szkoły Rolniczej w Wacynie k. Radomia 1921–1966",
       "BK 13561 „Prace różne” ok. 1970, 20 k.: działalność charytatywna w Radomiu, Rada Opiekuńcza Miejska i Polski Komitet Opiekuńczy w Radomiu, bartnictwo",
       "BK 13632 Jan Zadruski, „Wspomnienia żołnierza” 1971; BK 13633 Irena Hołyńska, „Wspomnienia z Polesia” 1971"]}',
   'https://platforma.bk.pan.pl/pl/search_results/210201', '{}',
   '2026-12-30 20:30+01', 'browser',
   'Same opisy katalogowe, rękopisów nie czytałem. Mikrofilmy mają m.in. BK 13553/1 (Mf 9905), 13554/3 (Mf 9906), 13558/1 (Mf 8834/1, 9907) i 13561 (Mf 9909); skanów online brak. Lata 1733–1796 w haśle przedmiotowym BK 13556 to daty z biogramu Hieronima, które Czeppe uznała za domysł (ochrzczony 1745, zm. 1797). Rok śmierci Hieronima „1972” w katalogu jest błędny (zm. 16.01.1975).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('bkpan:katalog:tukalski', 'hieronim-tukalski-nielubowicz', 'autor', 'pewne',
   'Autor wszystkich opisanych rękopisów BK 11924–11932 i 13552–13561. Tematy (Radom, PolKO, Pińszczyzna, Mutwica, Wiesznia, Cieszyn, Rodziewiczówna) zgadzają się z jego życiorysem.'),
  ('bkpan:katalog:tukalski', 'mateusz-tukalski-nielubowicz', 'wzmianka', 'pewne',
   'BK 13556: wypisy o „M. Tukalskim Nielubowiczu, sekretarzu skarbu litewskiego”. Katalog starodruków: „Wydał M. Tukalski Nielubowicz” (Dyaryusz 1784) i „[podp.] Mateusz Tukalski Nielubowicz” (Konstytucje 1784).')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, 'mateusz-tukalski-nielubowicz', 'wydawca', 'pewne'::pewnosc,
  'Katalog starodruków Biblioteki Kórnickiej, za Estreicherem (t. XV, s. 430): „Wydał M. Tukalski Nielubowicz”. W druku jest sekretarzem sejmowym (s. 11, 557). Zgodnie z tym piszą Uruski i Czeppe.'
from dokument d where d.klucz = 'polona:dyaryusz-seymu-grodzienskiego:1784';

update dokument set uwagi = uwagi || ' Estreicher XV, 430 (cytowany w katalogu BK, porcja 78) podaje: „Wydał M. Tukalski Nielubowicz”.'
where klucz = 'polona:dyaryusz-seymu-grodzienskiego:1784';

update pytanie set status = 'rozwiazane',
  wynik = 'Katalog BK PAN (rekord 210201): BK 13556 to nie wspomnienia rodzinne, tylko 7 kart wypisów Hieronima (ok. 1970) ze źródeł i literatury o Mateuszu, „sekretarzu skarbu litewskiego”. Hasło przedmiotowe podaje lata 1733–1796, czyli domysł z biogramu Hieronima. Skanu brak. Wspomnienia o Polesiu są w innych rękopisach (BK 11925–11929, „Panicz Włodzio” 13554, „Malwa” 13552) – zob. pytanie 68.'
where id = 44;

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (68, 'hieronim-tukalski-nielubowicz',
   'Kogo opisują autobiograficzne powieści Hieronima w Kórniku: „Panicz Włodzio” (BK 13554/1–6, części „Horowacha”, „Dublany”, „Poczapów”, „Droga do Poczapowa…”) i „Malwa” (BK 13552, „autentyczne losy stryjecznej siostry autora”)? Kim jest ta stryjeczna siostra?',
   'Rękopisy są tylko na miejscu w Kórniku (część na mikrofilmach: 13554/3 = Mf 9906). Można zamówić skan wybranych kart – decyzja właściciela. Najpierw sprawdzić „Pół wieku wspomnień” w Ossolineum (15444/II) i rozdział w „Czasie ziemiaństwa” (pytanie z porcji 68). Stryjeczna siostra = córka brata ojca Hieronima.',
   3, 'otwarte');
