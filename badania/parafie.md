# Mapa parafii i ksiąg metrykalnych (Radom, Kozienice, Wierzbica, Garbatka)

Data sprawdzenia: **29.12.2026**. Faza 1, punkt 2 planu. W tej fazie nie szukano żadnych osób ani nazwisk, sprawdzano tylko, jakie księgi istnieją i gdzie są.

## Jak czytać ten raport

- **AP** to Archiwum Państwowe w Radomiu (kod archiwum 58). Zespoły ASC mają tam nazwy typu „Urząd Stanu Cywilnego Parafii Rzymskokatolickiej X”, sygnatura `58/NNN/0`.
- **Geneteka**: lata z listy rejestrów województwa mazowieckiego (`07mz`) i świętokrzyskiego (`13sk`): [rejestry.php?lang=pol&w=07mz](https://geneteka.genealodzy.pl/rejestry.php?lang=pol&w=07mz). Ta strona zawiera listę wszystkich województw, pobrano ją **jednym** zapytaniem. Lata podaję tak, jak w podpowiedzi (`title`) przy linku, bo tam są luki. Skrócony zakres obok linku je ukrywa. U to urodzenia, M małżeństwa, Z zgony. `rid` to numer rejestru w Genetece (adres: `https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&w=07mz&rid=NNN`). Ten adres otwiera formularz dla parafii, ale niczego sam nie wyszukuje.
- **„?”** oznacza informację niepewną. Uzasadnienie jest zawsze obok.

## Stan serwisów (co się dało sprawdzić)

| Serwis | Wynik | Skutek |
|---|---|---|
| Geneteka (genealodzy.pl) | ✅ jedno pobranie listy rejestrów, HTTP 200 | lata indeksów są pewne (stan na 29.12.2026) |
| szukajwarchiwach.gov.pl | ❌ **blokada Incapsula** („Request unsuccessful. Incapsula incident…”), też na `robots.txt` | **nie udało się sprawdzić bezpośrednio**. Nie ponawiałem. Numery zespołów, lata i liczby skanów wziąłem z opisów stron szukajwarchiwach w wynikach wyszukiwarki internetowej (pośrednio). Adresy URL zespołów częściowo wyprowadziłem z numeracji (patrz niżej) |
| metryki.genealodzy.pl | ❌ **HTTP 403** („Request forbidden by administrative rules”) | **nie udało się sprawdzić**, nie ponawiałem |
| FamilySearch, katalog | ❌ strona katalogu przekierowuje do logowania | **wymaga logowania**, szczegółów filmów nie sprawdziłem |
| pl.wikipedia.org, diecezja.radom.pl, wikisource (SGKP) | ✅ | historia parafii |

**Adresy zespołów w szukajwarchiwach.** Wyszukiwarka zwracała strony zespołów AP Radom z numerami wewnętrznymi. Dla wszystkich dziewięciu zespołów, w których dało się dopasować numer zespołu do adresu, zachodzi ta sama zależność: `id = 28554 + numer zespołu` (np. 58/126 → 28680, 58/144 → 28698, 58/170 → 28724, 58/179 → 28733). Takie adresy oznaczam jako **prawdopodobne**. Pewny wprost jest tylko adres zespołu Wierzbica (wyszukiwarka podała go razem z opisem). Trzeba je potwierdzić ręcznie w przeglądarce.

---

## Tabela zbiorcza

| Parafia | Wyznanie | Od roku | Macierzysta | AP Radom: zespół i lata | Skany online | Geneteka U / M / Z |
|---|---|---|---|---|---|---|
| **Wierzbica**, św. Stanisława BM | rz.-kat. | XII/XIII w. (Wikipedia podaje 1275 i wzmiankę z 1198) | – | **58/170/0**, 1810–1945, 195 j.a. | tak, 3887 skanów (jakie lata: ?) | U: 1810–14, 16–40, **1907–26** / M: 1810–14, 16–40, 78–1903, **1914–44** / Z: 1810–14, 16–40, **1915–48** |
| **Gródek** (dawniej Grudek), Św. Trójcy | rz.-kat. | po 1598 | Sieciechów (wcześniej filia) | **nie ustalono** (?) | ? | U: 1764–1859, **1916–18, 20** / M: 1775–83, 85–1811, **1813–1937** / Z: 1767–81, 97–1870, 1884–88, **1916–51** |
| **Brzeźnica**, NSPJ i św. Leonarda | rz.-kat. | parafia samodzielna od 24.11.1919. Wcześniej filia Sieciechowa z własnymi księgami ASC od 1811 | Sieciechów | **58/126/0**, 1811–1919 (+ duplikaty 1919–1920 ?) | tak, 8211 skanów | U: **1812–1922** / M: **1812–1945** / Z: 1812–26, 28–79, **1915–37** |
| **Garbatka(-Letnisko)**, Nawiedzenia NMP | rz.-kat. | **22.02.1932** | **Gródek i Brzeźnica** | brak zespołu w AP (?) | nie | **brak w Genetece** |
| **Kozienice**, Św. Krzyża | rz.-kat. | 1557 | Świerże | **58/144/0**, 1810–1921 | tak, ok. 19 985 skanów | U: 1810–**1922** / M: 1797–**1944** / Z: 1752–1907, 1909–**47** |
| **Radom**, św. Jana Chrzciciela (fara) | rz.-kat. | średniowiecze | – | **58/156/0**, 1810–1941 | tak, 65 557 skanów | U: …1844–1858, 1861, 63, 66, 70, 76, 78–**1921** / M: …1881–1937, 1939–40 / Z: …1878–**1947** |
| **Radom**, Opieki NMP (dziś katedra) | rz.-kat. | 28.04.1921 | ? (prawdopodobnie fara) | nie ustalono | ? | U: brak / M: **1921–35** / Z: **1921–45** |
| **Radom**, Najśw. Serca Jezusowego | rz.-kat. | 28.04.1921 | ? | nie ustalono | ? | U: brak / M: **1921–34** / Z: **1921–47** |
| **Radom**, św. Stanisława BM (garnizonowa) | rz.-kat. (wojskowa) | ok. 1925–1930 ? | – | nie ustalono | ? | M: **1926–32** |
| **Radom**, św. Teresy (Borki) | rz.-kat. | 01.01.1939 | fara św. Jana | nie ustalono | ? | M: **1939** / Z: **1939** |
| **Radom**, św. Józefa | rz.-kat. | 30.04.1946 | ? | – | – | brak |
| **Radom**, parafia ewangelicko-augsburska | ewang.-augsb. | 1826 | – | **58/179/0**, 1830–1945 | tak, ok. 11 668 skanów | U: brak / M: **1920–21** / Z: **1910–22** |
| Policzna, św. Stefana | rz.-kat. | 1531 | Sieciechów | nie ustalono | ? | U: …1730–**1925** / M: …1773–**1936** / Z: …1772–**1929** |
| Sieciechów (parafia) i Sieciechów-Opactwo | rz.-kat. | średniowiecze (?) | – | **58/161/0** (lata: ?) | tak, ok. 13 200 skanów | Sieciechów: U 1907–21 / M 1907–45 / Z 1907–46. Opactwo: U …1803–1920 / M 1798–1945 / Z 1798–1952 |
| Oleksów (obejmował Gniewoszów) | rz.-kat. | ? | ? | **58/150/0**, 1810–1923 | tak, ok. 5994 skany | U: 1810–1920 / M: 1810–1936 / Z: 1810–1947 |
| Pionki (Zagożdżon) | rz.-kat. | przed 1927 (?) | ? (Jedlnia?) | nie ustalono | ? | M: 1927–43 / Z: 1927–47 |
| Jedlnia | rz.-kat. | ? | ? | nie ustalono | ? | U: 1768–75, 1810–62 / M: 1811–82, 1913–43 / Z: 1810–62, 1912–35, 41–46 |
| Zwoleń | rz.-kat. | ? | ? | nie ustalono | ? | U: …1797–1923 / M: …1797–1941 / Z: 1797–1942 |
| Kowala (Kowala-Stępocina) | rz.-kat. | ? | ? | **58/143/0** (lata: ?) | ? | U: …1906, 14–22 / M: …1866–1934 / Z: …1917–46 |
| Wolanów | rz.-kat. | ? | ? | nie ustalono | ? | U: 1871–1919 / M: 1810–1943 / Z: 1871–1952 |
| Jastrząb (pow. szydłowiecki) | rz.-kat. | XV w. | – | nie ustalono | ? | U: 1859, 61–64, 78–82, 1900–02, 13–19 / M: 1915–18, 20–29 / Z: 1915–45 |
| Iłża | rz.-kat. | ? | ? | **58/441/0**, 1876–1923, 1925 (inny opis: 1876–1942 ?) | tak, ok. 6994 skany | U: …1831–97, 1900, 02–03 / M: …1831–1901, 1916–17 / Z: …1831–90, 1914–46 |
| Szydłowiec | rz.-kat. | ? | ? | nie ustalono | ? | U: 1605–32, 1797–1923 / M: 1797–1945 / Z: …1873–1947 |
| Mirzec | rz.-kat. | ? | ? | nie ustalono | ? | U: 1810–1918 / M: 1811–1940 / Z: 1810–1948 (Geneteka: świętokrzyskie) |
| *Kozienice, okręg bóżniczy* | mojżeszowe | – | – | **58/186/0**, 1826–1942 | ? | Z: 1917 |
| *Radom, okręg bóżniczy* | mojżeszowe | – | – | **58/190/0**, 1826–1920 | ? | U: 1826–30, 36–40, 1917 / M: 1841, 1917 / Z: 1827–40 |

Uwaga do tabeli: liczba skanów pochodzi z opisu zespołu (pośrednio, przez wyszukiwarkę). Nie wiadomo, które roczniki są zeskanowane. Zwykle są to księgi starsze niż 100 lat (urodzenia) i 80 lat (śluby, zgony).

---

## Język akt i kalendarz (cały region, gubernia radomska)

- **1808–1867**: akta stanu cywilnego (od 1826 połączone z metrykami kościelnymi) po **polsku**.
- **od 1868 do ok. 1915–1917**: po **rosyjsku** (ukaz z 1867 r., wprowadzony od 1868 r.). Daty często podawane podwójnie: kalendarz juliański i gregoriański (różnica 12 dni w XIX w., 13 dni od 1900 r.).
- **ok. 1915–1918**: powrót do **polskiego**, w różnych parafiach w różnym czasie (okupacja austriacka po 1915 r.). Dla każdej księgi trzeba sprawdzić osobno.
- Starsze księgi kościelne (sprzed 1808 r. i część egzemplarzy parafialnych) po **łacinie**. Opis zespołu Brzeźnicy (58/126/0) podaje języki „rosyjski, polski, łaciński” ([zespół](https://www.szukajwarchiwach.gov.pl/en/zespol/-/zespol/28680)).
- Do 31.12.1945 proboszcz był jednocześnie urzędnikiem stanu cywilnego. Od 1.01.1946 akta prowadzą świeckie USC. Dlatego księgi z lat 1826–1945 istnieją w **dwóch egzemplarzach**: parafialnym (parafia lub Archiwum Diecezjalne w Radomiu) i duplikacie (AP Radom, młodsze roczniki w USC).
- Ograniczenie prawne: akty urodzeń młodsze niż 100 lat oraz akty małżeństw i zgonów młodsze niż 80 lat są w USC, a nie w AP. W 2026 r. do AP mogą już trafić urodzenia do 1926 r. oraz śluby i zgony do 1946 r.

---

## Sekcje dla poszczególnych parafii

### Wierzbica, parafia rz.-kat. św. Stanisława BM (pow. radomski)

- **Historia**: parafia z XII/XIII w. Wikipedia podaje rok 1275 w tabelce i wzmiankę z 1198 r. w tekście, bez wyjaśnienia rozbieżności. Diecezja krakowska, potem 1807–1818 kielecka, od 1818 sandomierska, dziś radomska. Dekanat radomski od 1854 r., szydłowiecki od 1941 r. Wydzielone później: Łączany (1984), Dąbrówka Warszawska (1998), Ruda Wielka (1984, z Kowali i Wierzbicy). W latach 1900–1946 parafia była więc większa niż dziś. Źródła: [Wikipedia: Parafia św. Stanisława w Wierzbicy](https://pl.wikipedia.org/wiki/Parafia_%C5%9Bw._Stanis%C5%82awa_w_Wierzbicy), [Parafia NSPJ w Rudzie Wielkiej](https://pl.wikipedia.org/wiki/Parafia_Naj%C5%9Bwi%C4%99tszego_Serca_Jezusowego_w_Rudzie_Wielkiej), [Dekanat wierzbicki](https://pl.wikipedia.org/wiki/Dekanat_wierzbicki).
- **AP Radom**: zespół **58/170/0** „Urząd Stanu Cywilnego Parafii Rzymskokatolickiej Wierzbica”, lata 1810–1945, 195 j.a., 2 serie, 3887 skanów: [szukajwarchiwach, zespół 28724](https://www.szukajwarchiwach.gov.pl/en/zespol/-/zespol/28724). Dane z opisu w wynikach wyszukiwarki, strona zablokowana dla mnie. **?** Nie wiadomo, które roczniki mają skany. 3887 skanów na 195 jednostek to średnio ok. 20 na jednostkę, więc zapewne nie wszystkie są zeskanowane.
- **Geneteka** (rid U 7936, M 3793, Z 7935): U 1810–14, 16–40, **1907–26** (skrócony zakres na liście: 1810–1925), M 1810–14, 16–40, 78–1903, **1914–44**, Z 1810–14, 16–40, **1915–48**. **Rok 1925 dla urodzeń jest zindeksowany. Śluby: luka 1904–1913.**
- **metryki.genealodzy.pl**: nie udało się sprawdzić (403).
- **FamilySearch**: wymaga logowania. Kolekcja zbiorcza [Poland, Radom, Roman Catholic Church Books, 1587–1966](https://www.familysearch.org/en/search/collection/1407440) (źródło: Archiwum Diecezjalne w Radomiu; według opisu urodzenia do 1912, śluby do 1937, zgony do 1982). **?** Nie sprawdzono, czy obejmuje Wierzbicę.

### Gródek (Grudek), parafia rz.-kat. Św. Trójcy (dziś gm. Policzna, pow. zwoleński)

- **Historia**: kościół w Gródku był pierwotnie filią parafii Sieciechów. Obecny kościół zbudowano w latach 1593–1595 z fundacji Andrzeja Kochanowskiego, poświęcono 24.10.1598. Parafia erygowana „po 1598 r.” (dokładna data nieznana). Do 2007 r. nazwa urzędowa wsi brzmiała **Grudek** (części: Stary Grudek, Nowy Grudek). **Dziś do parafii należą Garbatka-Dziewiątka, Garbatka Nowa i Garbatka-Zbyczyn.** Źródła: [diecezja.radom.pl: Gródek](https://diecezja.radom.pl/grodek-parafia-pw-swietej-trojcy/), [Wikipedia: Parafia Trójcy Świętej w Gródku](https://pl.wikipedia.org/wiki/Parafia_Tr%C3%B3jcy_%C5%9Awi%C4%99tej_w_Gr%C3%B3dku), [Wikipedia: Gródek (powiat zwoleński)](https://pl.wikipedia.org/wiki/Gr%C3%B3dek_(powiat_zwole%C5%84ski)).
- **AP Radom**: **nie ustalono.** Wyszukiwarka nie zwróciła zespołu „…Gródek” ani „…Grudek”, a szukajwarchiwach jest dla mnie zablokowane. Trzeba sprawdzić ręcznie (hasła: „Gródek”, „Grudek”, archiwum 58). Zespół jest prawdopodobny, bo AP Radom ma zespoły ASC wszystkich sąsiednich parafii.
- **Geneteka** (rid U 5979, M 158, Z 7722, nazwa „Gródek (Stary Grudek)”): U 1764–1859, **1916–18, 20**, M 1775–83, 85–1811, **1813–1937**, Z 1767–81, 97–1870, 1884–88, **1916–51**.
- **metryki / FamilySearch**: nie sprawdzono (403 / logowanie).

### Brzeźnica, parafia rz.-kat. Najśw. Serca Jezusowego i św. Leonarda (gm. Gniewoszów, pow. kozienicki)

- **Historia**: kościół od XV w. jako filia opactwa w Sieciechowie. **Samodzielna parafia od 24.11.1919** (bp Marian Ryx). Kościół z 1911–1914 zniszczony w 1914 r., obecny z lat 1925–1934. Źródła: [diecezja.radom.pl: Brzeźnica](https://diecezja.radom.pl/brzeznica-parafia-pw-najswietszego-serca-jezusowego-sw-leonarda/), [Wikipedia](https://pl.wikipedia.org/wiki/Parafia_Naj%C5%9Bwi%C4%99tszego_Serca_Jezusowego_i_%C5%9Bw._Leonarda_w_Brze%C5%BAnicy).
- **AP Radom**: **58/126/0** „Urząd Stanu Cywilnego Parafii Rzymskokatolickiej Brzeźnica”, 1811–1919, 175 j.a., 8211 skanów, języki: rosyjski, polski, łaciński. Według opisu siedzibą urzędnika była Brzeźnica, filia parafii Sieciechów. Adres prawdopodobny: [zespół 28680](https://www.szukajwarchiwach.gov.pl/en/zespol/-/zespol/28680). **?** W wynikach wyszukiwarki pojawiły się też duplikaty Brzeźnicy z lat 1919 i 1920, nie wiadomo, w którym zespole.
- **Geneteka** (rid U 5090, M 3838, Z 5105): U **1812–1922** (bez luk), M **1812–1945**, Z 1812–26, 28–79, **1915–37**.

### Garbatka(-Letnisko), parafia rz.-kat. Nawiedzenia NMP (pow. kozienicki)

- **Historia**: po I wojnie światowej powstała kaplica w przebudowanym spichlerzu wojskowym. W 1926 r. dobudowano prezbiterium, w 1929 r. kruchtę. Od 1929 r. na miejscu mieszkał ks. Wincenty Wojtaśkiewicz, organizator parafii (zginął w Auschwitz w 1942 r.). **Parafię erygował 22.02.1932 bp Włodzimierz Jasiński, z części parafii Gródek i Brzeźnica.** Dziś należą do niej Garbatka-Letnisko, Garbatka Długa, Molendy i Ponikwa. Źródła: [diecezja.radom.pl: Garbatka](https://diecezja.radom.pl/garbatka-parafia-pw-nawiedzenia-nmp/), [Wikipedia: Parafia Nawiedzenia NMP w Garbatce](https://pl.wikipedia.org/wiki/Parafia_Nawiedzenia_Naj%C5%9Bwi%C4%99tszej_Maryi_Panny_w_Garbatce).
- **AP Radom**: nie znaleziono zespołu (**?**). Księgi z lat 1932–1945 są **prawdopodobnie** w parafii (egzemplarz parafialny) oraz w USC Garbatka-Letnisko (duplikaty). Urodzenia z lat 1932–1945 są młodsze niż 100 lat, więc na pewno nie ma ich jeszcze w AP. Śluby i zgony do 1945 r. mogły już trafić do AP, ale tego nie sprawdzono.
- **Geneteka**: **brak parafii Garbatka na liście.**

### Kozienice, parafia rz.-kat. Św. Krzyża

- **Historia**: kościół z 1394 r. (fundacja Jagiełły), początkowo należał do parafii Świerże. **Parafia erygowana w 1557 r.** Obecny kościół z lat 1868–1869. Źródło: [Wikipedia: Parafia Świętego Krzyża w Kozienicach](https://pl.wikipedia.org/wiki/Parafia_%C5%9Awi%C4%99tego_Krzy%C5%BCa_w_Kozienicach). Druga parafia, Świętej Rodziny, jest powojenna (**?**, roku nie sprawdzono).
- **AP Radom**: **58/144/0**, 1810–1921, 2 serie, ok. 19 985 skanów (np. 58/144/0/1/1: księga urodzeń 1810–1811). Adres prawdopodobny: [zespół 28698](https://www.szukajwarchiwach.gov.pl/en/zespol/-/zespol/28698?_Zespol_delta=60).
- **Geneteka** (rid U 4054, M 5212, Z 5213): U …1792, **1810–1922**, M …1797–**1944**, Z 1752–1907, **1909–47**.
- Inne wyznania w Kozienicach: zespół 58/186/0 USC Okręgu Bóżniczego Kozienice (1826–1942, adres prawdopodobny: [zespół 28740](https://www.szukajwarchiwach.gov.pl/en/zespol/-/zespol/28740)). Istniała też parafia prawosławna (zespół z lat 1911–1915, numeru nie ustalono). Filia ewangelicka w Kozienicach należała do parafii w Radomiu (patrz niżej).

### Radom, parafie rzymskokatolickie istniejące w latach 1900–1946

| Parafia | Erygowana | Uwagi |
|---|---|---|
| św. Jana Chrzciciela (fara) | średniowiecze | jedyna parafia miejska do 1921 r. AP **58/156/0**, 1810–1941, 65 557 skanów, adres prawdopodobny: [zespół 28710](https://www.szukajwarchiwach.gov.pl/en/zespol/-/zespol/28710). Geneteka rid U 1888, M 2078, Z 1930 |
| Opieki NMP | **28.04.1921** (bp Marian Ryx) | [Wikipedia](https://pl.wikipedia.org/wiki/Parafia_Opieki_Naj%C5%9Bwi%C4%99tszej_Maryi_Panny_w_Radomiu). Geneteka M 1921–35, Z 1921–45 (rid 8418, 10715) |
| Najśw. Serca Jezusowego | **28.04.1921** (bp Marian Ryx) | [Wikipedia](https://pl.wikipedia.org/wiki/Parafia_Naj%C5%9Bwi%C4%99tszego_Serca_Jezusowego_w_Radomiu). Geneteka M 1921–34, Z 1921–47 (rid 3332, 3333) |
| św. Stanisława BM, garnizonowa | **?** (dawna cerkiew św. Mikołaja, przebudowa od 1925 r. przez ok. 5 lat) | [Gość Radomski](https://radom.gosc.pl/doc/4708697.Swiatynia-ludzi-sluzby). Parafia wojskowa. Daty erekcji nie ustalono. Geneteka M 1926–32 (rid 9617) |
| św. Teresy od Dzieciątka Jezus (Borki) | **01.01.1939** (bp Jan Kanty Lorek), z parafii św. Jana | [Wikipedia](https://pl.wikipedia.org/wiki/Parafia_%C5%9Bw._Teresy_od_Dzieci%C4%85tka_Jezus_w_Radomiu). Geneteka M 1939, Z 1939 (rid 11743, 11744) |
| św. Józefa | **30.04.1946** | [Wikipedia](https://pl.wikipedia.org/wiki/Parafia_%C5%9Bw._J%C3%B3zefa_w_Radomiu). Graniczny rok, poza zakresem ASC parafialnego |
| (św. Wacława) | – | parafia dawna. Geneteka ma tylko księgi 1636–1797 (rid 11530, 12057, 12579), więc dla lat 1850–1946 nie ma znaczenia |

**?** Zespołów AP dla parafii z 1921 i 1939 r. nie ustalono. Wyszukiwarka zwracała tylko zespół fary 58/156/0, a jego lata (1810–1941) mogą obejmować również te parafie. Trzeba sprawdzić ręcznie. Wsie wokół dawnego Radomiu (dziś dzielnice) mogły należeć do parafii wiejskich (np. Jedlińsk, Wolanów, Kowala). Trzeba to ustalić osobno, gdy znane będzie konkretne miejsce.

### Radom, parafia ewangelicko-augsburska (luterańska)

- **Historia**: erygowana w **1826**. W 1827 r. nabyła dawny kościół NMP, pierwsze nabożeństwo w 1828 r. Źródło: katalog AP Radom „Aż do dziś… 200 lat Parafii Ewangelicko-Augsburskiej w Radomiu” ([PDF](https://www.radom.ap.gov.pl/download/APR_Katalog_Az_do%20dzis...%20200_lat_Parafii%20Ewangelicko-Augsburskiej_w_Radomiu.pdf); daty z opisu w wynikach wyszukiwarki, sam PDF nie dał się odczytać jako tekst). Według opisu zespołu AP pastor był urzędnikiem stanu cywilnego od 1830 r., a od **1840** parafia miała **filie w Jaworze i w Kozienicach**. Data 1840 dla filii pochodzi też z angielskojęzycznego zestawienia SGGEE ([Parish Formation History](https://www.sggee.org/research/ParishFormationHistory.html), strona renderowana skryptem, odczytana tylko z opisu w wyszukiwarce), więc **?**.
- **AP Radom**: **58/179/0** „Urząd Stanu Cywilnego Parafii Ewangelicko-Augsburskiej w Radomiu”, 1830–1945, 2 serie, ok. 11 668 skanów. Adres prawdopodobny: [zespół 28733](https://www.szukajwarchiwach.gov.pl/en/zespol/-/zespol/28733).
- **Geneteka**: „Radom (ewang.)”: U brak, M **1920–21** (rid 8666), Z **1910–22** (rid 10905). Indeksy są więc szczątkowe.
- **Wniosek dla Szlezyngierów**: ewangelicy z Kozienic i Garbatki należeli w XIX w. i do 1945 r. **najpewniej** do parafii w Radomiu (filia Kozienice). Własnej parafii luterańskiej w Kozienicach ani w Garbatce w tych źródłach nie znalazłem (**?**). Ciekawostka archiwalna: w Instytucie Pileckiego jest niemiecki wykaz z 1942 r. ewangelickich ksiąg z Dystryktu Radom, przechowywanych wtedy w Krakowie ([opis](https://archiwum.instytutpileckiego.pl/dlibra/publication/20822/edition/18889/content)).
- Nazwisko Schlesinger występowało też wśród Żydów. Na wszelki wypadek: USC Okręgu Bóżniczego **Radom 58/190/0** (1826–1920, adres prawdopodobny: [zespół 28744](https://www.szukajwarchiwach.gov.pl/en/zespol/-/zespol/28744)) oraz **Kozienice 58/186/0** (1826–1942). To tylko wskazanie, gdzie leżą księgi. Wyznania rodziny nie przesądzam.

### Sąsiedzi Garbatki

- **Policzna**, św. Stefana: erygowana w 1531 r. Wcześniej kaplica w XV w. należała do parafii Sieciechów. W 1892 r. ślub Stefana Żeromskiego. Źródła: [Wikipedia](https://pl.wikipedia.org/wiki/Parafia_%C5%9Bw._Stefana_w_Policznie), [diecezja.radom.pl](https://diecezja.radom.pl/policzna-parafia-pw-sw-stefana/). AP: nie ustalono. Geneteka (rid U 1885, M 4494, Z 4495): U do 1925, M do 1936, Z do 1929 (szczegóły w tabeli).
- **Sieciechów**: AP **58/161/0**, 161 j.a., ok. 13 200 skanów. Według opisu od 1824 r. obrzędy odprawiano na zmianę w kościele parafialnym w Sieciechowie i w kościele poklasztornym („Opactwo”). Adres prawdopodobny: [zespół 28715](https://www.szukajwarchiwach.gov.pl/en/zespol/-/zespol/28715). Geneteka ma dwa rejestry: „Sieciechów” (U 1907–21, M 1907–45, Z 1907–46; rid 1889, 2895, 2896) i „Sieciechów-Opactwo” (U …1803–1920, M 1798–1945, Z 1798–1952; rid 3837, 3532, 4117). **?** Rok powstania parafii: średniowiecze, nie sprawdzono.
- **Oleksów** (obejmował miasteczko Gniewoszów): AP **58/150/0**, 1810–1923, 193 j.a., ok. 5994 skany. Adres prawdopodobny: [zespół 28704](https://www.szukajwarchiwach.gov.pl/en/zespol/-/zespol/28704). Geneteka: U 1810–1920, M 1810–1936, Z 1810–1947 (rid 1882, 1903, 1926). Osobnej parafii „Gniewoszów” w Genetece nie ma.
- **Pionki (Zagożdżon)**: do 1932 r. osada nazywała się Zagożdżon. Geneteka: M 1927–43, Z 1927–47 (rid 4109, 8524), więc parafia istniała przed 1927 r. (**?**, daty erekcji nie ustalono).
- **Jedlnia** i **Jedlnia-Letnisko** (Geneteka: Jedlnia-Letnisko M 1921–43, Z 1921–45). FamilySearch ma w katalogu: [Jedlnia (Kozienice), Radom Roman Catholic Diocese church books, 1679–1946](https://www.familysearch.org/th/search/catalog/2019624) (tytuł z wyników wyszukiwarki, szczegóły po zalogowaniu).
- **Zwoleń**: Geneteka U do 1923, M do 1941, Z do 1942 (rid 5905, 5806, 5947).

### Sąsiedzi Wierzbicy (istniejący w latach 1900–1946)

Dziś najbliższe parafie to Łączany, Ruda Wielka i Dąbrówka Warszawska, ale powstały w latach 1984–1998, więc dla lat 1850–1946 ich nie ma. Ich wsie należały wtedy do Wierzbicy lub Kowali.

- **Kowala (Kowala-Stępocina)**, ok. 9 km na północ: AP **58/143/0** (z sygnatury jednostki [58/143/0/1/17, duplikat 1838](https://www.szukajwarchiwach.gov.pl/en/jednostka/-/jednostka/2928301)). Lat zespołu nie ustalono. Geneteka: U szczątkowo (1906, 1914–22), M 1866–1934, Z 1917–46.
- **Wolanów**, na północny zachód: AP nie ustalono. Geneteka: U 1871–1919, M 1810–1943, Z 1871–1952.
- **Jastrząb** (pow. szydłowiecki), na zachód: parafia z XV w. (w 1435 r. przeniesiono do niej parafię z Gąsaw; [P. Kardyś, „Oppidi Iastszemb”](https://ojs.academicon.pl/np/article/download/4302/5025)). FamilySearch: [Kopie księg metrykalnych 1810–1877 (WeRelate, opis filmu FHL)](https://www.werelate.org/wiki/Source:Jastrz%C4%85b%2C_Kielce%2C_Poland._Kopie_Ksi%C4%99g_Metrykalnych%2C_1810-1877). Geneteka: U szczątkowo, M 1915–18, 20–29, Z 1915–45. **?** Rejestr Geneteki nazywa się tylko „Jastrząb”. Zakładam, że chodzi o tę parafię, bo w województwie mazowieckim jest tylko jeden taki rejestr.
- **Iłża**, na południowy wschód: AP **58/441/0**, 1876–1923, 1925, 98 j.a., ok. 6994 skany. Inny opis podaje 1876–1942 (**?**). Adresu zespołu nie ustalono. Geneteka: U do 1903, M do 1901 i 1916–17, Z 1914–46.
- **Szydłowiec**, na zachód: Geneteka U 1797–1923, M 1797–1945, Z do 1947. AP nie ustalono.
- **Mirzec**, na południe (Geneteka, świętokrzyskie): U 1810–1918, M 1811–1940, Z 1810–1948.
- **Orońsko**, na północny zachód: **?** W Genetece brak rejestru. Roku erekcji nie ustalono.

---

## Garbatka: co to za miejsce i do jakiej parafii należała w różnych latach

**Miejscowości o nazwie Garbatka.** W okolicy Radomia i Kozienic wszystkie leżą w **gminie Garbatka-Letnisko, pow. kozienicki** ([Wikipedia: Gmina Garbatka-Letnisko](https://pl.wikipedia.org/wiki/Gmina_Garbatka-Letnisko)):

1. **Garbatka-Letnisko**: dawna wieś Garbatka. Od budowy kolei w 1885 r. rozwinęło się tu letnisko i stacja kolejowa ([Wikipedia](https://pl.wikipedia.org/wiki/Garbatka-Letnisko)).
2. **Garbatka Długa**
3. **Garbatka Nowa**
4. **Garbatka-Dziewiątka**
5. **Garbatka-Zbyczyn**

Gdzie indziej w Polsce: Garbatka w gm. Lesznowola (pow. piaseczyński) i Garbatka w gm. Rogoźno (pow. obornicki, Wielkopolska). Obie są daleko od Radomia ([Wikipedia: Garbatka](https://pl.wikipedia.org/wiki/Garbatka)).

**Przynależność parafialna w czasie:**

| Okres | Parafia | Źródło / pewność |
|---|---|---|
| XV w. | Policzna (wówczas siedziba parafii, Garbatka wśród jej wsi), równolegle kościoły w okolicy były filiami Sieciechowa | lokalne opracowanie historyczne na garbatkaletnisko.pl (serwer zwracał błąd 500, treść znam z wyników wyszukiwarki). **niepewne** |
| ok. 1600 – XIX w. | **Gródek (Grudek)** | Słownik geograficzny Królestwa Polskiego, t. II (ok. 1881): „Garbatka, wś i folw., pow. kozienicki, gm. Policzna, **par. Gródek**”, 1827: 61 domów, 461 mieszkańców; później 101 domów, 715 mieszkańców ([wikisource, t. II, s. 483](https://wikisource.org/wiki/Page:PL_S%C5%82ownik_geograficzny_Kr%C3%B3lestwa_Polskiego_i_innych_kraj%C3%B3w_s%C5%82owia%C5%84skich._T._2.djvu/483)). **pewne dla XIX w.** |
| 1919–1932 | **Gródek** albo **Brzeźnica** (Brzeźnica samodzielna od 24.11.1919, wcześniej filia Sieciechowa z własnymi księgami ASC od 1811 r.) | diecezja: parafię Garbatka wydzielono „z parafii Gródek i Brzeźnica” ([diecezja.radom.pl](https://diecezja.radom.pl/garbatka-parafia-pw-nawiedzenia-nmp/)). **pewne, że z tych dwóch. Niepewne, która część Garbatki należała do której parafii** |
| ok. 1920–1932 | kaplica w Garbatce (od 1929 r. stały duszpasterz), ale bez praw parafialnych | chrzty i śluby z tej kaplicy były **prawdopodobnie** zapisywane w księgach Gródka lub Brzeźnicy. **niepewne** |
| od 22.02.1932 | **Garbatka** (Nawiedzenia NMP): Garbatka-Letnisko, Garbatka Długa, Molendy, Ponikwa | [diecezja.radom.pl](https://diecezja.radom.pl/garbatka-parafia-pw-nawiedzenia-nmp/). **pewne** |
| od 1932 do dziś | **Gródek** nadal dla Garbatki-Dziewiątki, Garbatki Nowej i Garbatki-Zbyczyna | [Wikipedia: Parafia Trójcy Świętej w Gródku](https://pl.wikipedia.org/wiki/Parafia_Tr%C3%B3jcy_%C5%9Awi%C4%99tej_w_Gr%C3%B3dku). **pewne dla stanu dzisiejszego, dla lat 1932–1946 prawdopodobne** |

**Co to znaczy dla urodzenia ok. 1915–1928 „w Garbatce”:** szukać w **Gródku i w Brzeźnicy**. Przy Brzeźnicy sprawdzić też Sieciechów, bo do 1919 r. Brzeźnica była jego filią, choć prowadziła własne księgi ASC. Własnej parafii Garbatka w tym okresie jeszcze nie było. Jeśli urodzenie było w latach 1932–1946, szukać w księgach parafii Garbatka (parafia lub USC Garbatka-Letnisko) albo Gródek, zależnie od wsi.

Ewangelicy z Garbatki: **prawdopodobnie** parafia ewangelicko-augsburska w Radomiu, filia Kozienice (patrz wyżej).

---

## Od czego zacząć szukanie

Kolejność według siły tropu (zgodnie z `PLAN.md`). Każdy krok to jedno konkretne miejsce do przejrzenia, ręcznie lub przez wspólną kolejkę z limiterem.

1. **Wierzbica, urodzenie 1925 (linia Cielniak/Klimer).**
   - Geneteka, parafia Wierzbica, urodzenia (rid 7936, indeks 1907–1926 obejmuje 1925).
   - Potem skan: AP Radom 58/170/0, seria ksiąg 1925 (rocznik 1925 jest starszy niż 100 lat, więc powinien być w AP). Sprawdzić w szukajwarchiwach ([zespół 28724](https://www.szukajwarchiwach.gov.pl/en/zespol/-/zespol/28724)), czy rocznik 1925 ma skany. To trzeba zrobić ręcznie, bo strona blokuje automaty.
   - Akt urodzenia z 1925 r. podaje wiek rodziców, co pozwala zawęzić rok ich ślubu i urodzenia.
2. **Wierzbica, ślub rodziców ok. 1910–1925.**
   - Geneteka Wierzbica, małżeństwa (rid 3793): indeks obejmuje **1914–1944**. **Lata 1904–1913 nie są zindeksowane**, dla nich zostają skany AP 58/170/0 lub FamilySearch.
   - Jeśli ślubu nie ma w Wierzbicy: parafia panny młodej. Najpierw Kowala (M 1866–1934), Wolanów (M 1810–1943), Jastrząb (M tylko 1915–18, 20–29), Iłża (M zindeksowane tylko do 1901 i 1916–17; lata 1902–1915 i od 1918 bez indeksu), Szydłowiec (M 1797–1945), Mirzec (M 1811–1940).
3. **Garbatka, urodzenie ok. 1915–1928 (linia Szlezyngier/Budzyńska).**
   - Geneteka: **Brzeźnica, urodzenia** (indeks 1812–1922, pełny), **Gródek, urodzenia** (tylko 1916–18 i 1920).
   - Roczniki 1919, 1921–1926 w Gródku i 1923–1926 w Brzeźnicy nie są zindeksowane. Trzeba je przejrzeć na skanach (AP Radom: Brzeźnica 58/126/0, Gródek: zespół do ustalenia ręcznie) albo zamówić kwerendę w AP Radom.
   - Lata 1927–1928 to akty młodsze niż 100 lat, więc USC (prawdopodobnie Garbatka-Letnisko lub Policzna, **?**).
   - Rodzice (Karol i Józefa z Budzyńskich): ślub prawdopodobnie przed 1915–1928, więc Geneteka Brzeźnica M (1812–1945) i Gródek M (1813–1937). To najmocniejsze indeksy w okolicy Garbatki.
4. **Szlezyngier jako ewangelicy.** Jeśli w księgach rzymskokatolickich ich nie ma: parafia ewangelicko-augsburska w Radomiu, AP 58/179/0 (1830–1945). Indeksów Geneteki tu prawie nie ma (M 1920–21, Z 1910–22), więc zostają skany zespołu. Trzeba ustalić ręcznie w szukajwarchiwach, które roczniki są zeskanowane.
5. **Kozienice** (gdyby pojawiło się to miasto): Geneteka U do 1922, M do 1944, Z do 1947, AP 58/144/0.
6. **Radom** (linie Kucharski i Sikora, na razie bez danych): przed 1921 r. jedyna parafia miejska to fara św. Jana (Geneteka U do 1921, M do 1940, Z do 1947). Po 1921 r. także Opieki NMP i Najśw. Serca Jezusowego (Geneteka bez urodzeń), od 1939 r. św. Teresy.

**Do zrobienia ręcznie przez właściciela** (serwisy blokują automaty):
- szukajwarchiwach.gov.pl: potwierdzić adresy zespołów, znaleźć zespół Gródka (Grudka), Policznej, Wolanowa, parafii radomskich z 1921 r., i sprawdzić, które roczniki mają skany.
- metryki.genealodzy.pl: sprawdzić, czy są skany Wierzbicy, Gródka, Brzeźnicy, Radomia (ewang.).
- FamilySearch (po zalogowaniu): katalog dla Wierzbicy, Gródka, Brzeźnicy, Garbatki. Sprawdzić, czy kolekcja 1407440 (księgi z Archiwum Diecezjalnego w Radomiu) zawiera te parafie.

## Lista niepewności

1. **szukajwarchiwach.gov.pl**: blokada, dane zespołów tylko pośrednio. Adresy URL poza Wierzbicą wyprowadzone z zależności `id = 28554 + numer zespołu` (zgodnej dla 9 zespołów). Trzeba je potwierdzić.
2. **Zespół AP dla Gródka (Grudka)**: nie znaleziono. Także Policzna, Wolanów, Jastrząb, Szydłowiec, Zwoleń, Jedlnia, Pionki, parafie radomskie z 1921 i 1939 r.
3. **Które roczniki mają skany** w zespołach AP: nieznane (znamy tylko liczbę skanów).
4. **metryki.genealodzy.pl**: 403, nic nie sprawdzono.
5. **FamilySearch**: wymaga logowania. Opis kolekcji 1407440 (lata: urodzenia do 1912, śluby do 1937, zgony do 1982) znam tylko z wyników wyszukiwarki.
6. **Podział Garbatki między Gródek i Brzeźnicę przed 1932 r.**: nieustalony. Także to, czy chrzty w kaplicy w Garbatce (1920–1932) zapisywano w Gródku czy w Brzeźnicy.
7. **Wcześniejsza (XV w.) przynależność Garbatki do Policznej**: tylko z lokalnego opracowania, serwer gminy zwracał błąd 500.
8. **Filia ewangelicka w Kozienicach od 1840 r.**: dwa pośrednie źródła (opis zespołu AP, zestawienie SGGEE). Nie wiadomo, czy filia prowadziła własne księgi.
9. **Rok erekcji**: Wierzbica (1198 czy 1275), Gródek (po 1598), Sieciechów, Oleksów, Pionki, Jedlnia, Zwoleń, Wolanów, Kowala, Iłża, Szydłowiec, Orońsko, parafia garnizonowa w Radomiu: nie ustalone lub tylko w przybliżeniu.
10. **Rejestr „Jastrząb” w Genetece**: zakładam, że to Jastrząb w pow. szydłowieckim.
11. **Język akt**: powrót z rosyjskiego na polski w latach 1915–1918 różnie w różnych parafiach. Sprawdzić przy każdej księdze.
12. **Księgi Garbatki 1932–1945**: miejsce przechowywania (parafia, USC Garbatka-Letnisko, AP) nie zostało sprawdzone.
