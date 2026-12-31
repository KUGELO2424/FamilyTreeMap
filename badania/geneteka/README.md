# Geneteka: jak szukamy

Zasady: `badania/zasady.md`. Tylko pojedyncze wyszukiwania w przeglądarce, **co najmniej 2 minuty odstępu** (robots.txt: `Crawl-delay: 120`). Wyników nie publikujemy, trzymamy lokalnie w `wyniki/`.

## Parametry adresu (sprawdzone 29.12.2026)

`https://geneteka.genealodzy.pl/index.php?op=gt&lang=pol&bdm=<B|S|D>&w=<województwo>&rid=<id>&search_lastname=&search_name=&search_lastname2=&search_name2=&from_date=&to_date=`

- `bdm`: `B` urodzenia, `S` śluby, `D` zgony.
- **`rid` jest inny dla każdego rodzaju aktu w tej samej parafii.** Przy złym `rid` strona po cichu pokazuje urodzenia. Najpewniej przełączać rodzaj zakładkami nad tabelą: ich linki mają właściwy `rid`.
- Opcje (checkboxy): `exac=1` dokładne, `pair=1` para, `parents=1` bez rodziców, `near=1` parafie w promieniu 15 km.
- Daty urodzenia, miejsce przechowywania ksiąg i linki do skanów (FamilySearch, metryki) są w dymkach i ikonach przy wierszu.
- Wiele aktów z lat 1915–1925 jest zindeksowanych dwa razy: z księgi parafialnej i z duplikatu w AP Radom.

| Parafia | woj. | U (B) | M (S) | Z (D) |
|---|---|---|---|---|
| Wierzbica | 07mz | 7936 | 3793 | 7935 |
| Gródek (Stary Grudek) | 07mz | 5979 | 158 | 7722 |
| Brzeźnica (pow. kozienicki) | 07mz | 5090 | 3838 | 5105 |
| Kozienice | 07mz | 4054 | 5212 | 5213 |
| Radom św. Jan Chrzciciel | 07mz | 1888 | 2078 | 1930 |
| Radom (ewang.) | 07mz | — | 8666 | 10905 |

Wyszukiwanie w całym województwie: `rid=B|S|D` (litera zamiast numeru) i `bdm` tej samej litery. „Wyszukaj nazwisko w zasobach”: `op=se&search_lastname=..&search_lastname2=..` pokazuje liczby wpisów w każdym województwie.

**Co jest zindeksowane** (strona „Opracowane zasoby”, dymki przy nazwie parafii, 29.12.2026):

| Parafia | U | M | Z |
|---|---|---|---|
| Wierzbica | 1810–14, 1816–40, 1907–26 | 1810–14, 1816–40, 1878–1903, 1914–44 | 1810–14, 1816–40, 1915–48 |

Pusty wynik w latach spoza tych zakresów nic nie znaczy: wtedy trzeba przeglądać skany (metryki, AP Radom, kod 0170d).

## Dziennik wyszukiwań

| Czas | Rodzaj | Parafia | Zapytanie | Wynik | Plik |
|---|---|---|---|---|---|
| 29.12 12:0x | B | Wierzbica | Cielniak 1907–1926 | 8 wierszy (4 akty Jana i Grzegorza) | `wyniki/B-07mz-7936-cielniak-1907-1926.json` |
| 29.12 12:35 | S (zły rid) | Wierzbica | Cielniak 1895–1925, near | strona pokazała urodzenia: zapytanie stracone | — |
| 29.12 12:40 | S | Wierzbica | Klimer 1860–1944, near | 7 wierszy: śluby 1895 (Feliks+Katarzyna Bieniek), 1919 (Jan Cielniak+Stanisława), 1930, 1943; 1893 Karolina Klimer z d. Siwirska | `wyniki/S-07mz-3793-klimer-1860-1944-near.json` |
| 29.12 12:41 | S | Wierzbica | Duralski 1920–1944, near (**za wcześnie, ~45 s**) | 38 wierszy, nic o Stanisławie | `wyniki/S-07mz-3793-duralski-1920-1944-near.json` |
| 29.12 12:41 | skan | metryki | Wierzbica 1895 małżeństwa, 41-45.jpg | odczyt aktu 44/1895 | `../skany/1895-wierzbica-M-44-klimer-bieniek.md` |
| 29.12 12:44 | D | Wierzbica | Cielniak 1900–1948, near | 7 wierszy: zgon Jana 08.04.1938 (akt 16/1938) | `wyniki/D-07mz-7935-cielniak-1900-1948-near.json` |
| 29.12 12:46 | S | Wierzbica | Cielniak 1860–1894, near | 0 wyników | `wyniki/S-07mz-3793-cielniak-1860-1894-near.json` |
| 29.12 12:48 | S | Wierzbica | Wojtala 1860–1903, near | 17 wierszy, wszystkie Iłża, nic trafnego | `wyniki/S-07mz-3793-wojtala-1860-1903-near.json` |
| 29.12 12:50 | B | Wierzbica | Cielniak 1880–1906, near | 0 wyników | `wyniki/B-07mz-7936-cielniak-1880-1906-near.json` |
| 29.12 13:02 | D | Wierzbica | Klimer 1860–1948, near | 6 wierszy: zgon Feliksa 20.12.1935 Szczepanówka (akt 80/1935), dzieci Maryanny Klimer i Balany | `wyniki/D-07mz-7935-klimer-1860-1948-near.json` |
| 29.12 13:04 | B | Wierzbica | Bieniek 1855–1885, near | 12 wierszy spoza Wierzbicy; urodzenia Wierzbicy z tych lat chyba niezindeksowane | `wyniki/B-07mz-7936-bieniek-1855-1885-near.json` |
| 29.12 13:06 | rejestry | — | Opracowane zasoby, mazowieckie | zakresy indeksu Wierzbicy; `rid` Gródka, Brzeźnicy, Radomia, Kozienic (tabela wyżej) | — |
| 29.12 13:11 | S | Brzeźnica (rid 3838) | Szlezyngier 1890–1945, near | 0 wyników | `wyniki/S-07mz-3838-szlezyngier-1890-1945-near.json` |
| 29.12 13:13 | S | Brzeźnica (rid 3838) | Budzyńska Józefa 1890–1935, near | 0 wyników | `wyniki/S-07mz-3838-budzynska-jozefa-1890-1935-near.json` |
| 29.12 13:15 | formularz | — | Wyszukaj nazwisko w zasobach (sam formularz) | — | — |
| 29.12 13:17 | występowanie | cała baza | Szlezyngier (niedokładnie) | mazowieckie 57/50/31, świętokrzyskie 52/39/38 (U/Z/M) | `wyniki/SE-szlezyngier-wystepowanie.json` |
| 29.12 13:19 | S | mazowieckie, wszystkie | Szlezyngier | 31 ślubów: **Karol Roman + Józefa Budzyńska, Lekowo 1925, akt 22**; rodzeństwo w Radomiu | `wyniki/S-07mz-wszystkie-szlezyngier.json` |
| 29.12 13:21 | B | mazowieckie, wszystkie | Szlezyngier | 57 (oglądane 50, do 1918); brak dzieci Franciszka i Cecylii | `wyniki/B-07mz-wszystkie-szlezyngier.json` |
| 29.12 13:23 | występowanie | cała baza | Szlezyngier + Kowalska | mazowieckie Z 3, M 5; świętokrzyskie U 2, Z 1 | `wyniki/SE-szlezyngier-kowalska-wystepowanie.json` |
| 29.12 13:25 | B | świętokrzyskie, wszystkie | Szlezyngier + Kowalska | 2: Zygmunt Izydor 1893 Rytwiany (Staszów), Antoni 1905 Suchowola (Osiek) | `wyniki/B-13sk-wszystkie-szlezyngier-kowalska.json` |
| 29.12 13:27 | B | świętokrzyskie, wszystkie | Szlezengier 1885–1912 | 18 wierszy, brak Karola Romana | `wyniki/B-13sk-wszystkie-szlezengier-1885-1912.json` |
| 29.12 13:39–13:46 | GenBaza (Chrome właściciela) | Lekowo 1925 MZ | robots.txt (przekierowanie), regulamin, rocznik, strony 11 i 13 | akt 22/1925 odczytany | `badania/skany/1925-lekowo-M-22-szlezyngier-budzynska.md` |
| 29.12 13:50 | rejestry | — | Opracowane zasoby (wszystkie tereny) | Niekrasów: U rid 9, M 8, Z 12; Tursko tylko do 1863 | — |
| 29.12 13:52 | B | Niekrasów (rid 9) | imię Karol, bez nazwiska, 1898–1901 | 0 (bez nazwiska nie szuka) | `wyniki/B-13sk-9-niekrasow-1895-1905-test.json` |
| 29.12 13:54 | B | Niekrasów (rid 9) | Nowak 1895–1905 (test zasięgu) | 14, lata 1895–1904: indeks skrócony, bez rodziców | `wyniki/B-13sk-9-niekrasow-1895-1905-test.json` |
| 29.12 13:54–13:58 | metryki | Niekrasów (zespół 0243d, `id456`) | wyszukiwarka, powiat staszowski, zespół | skany tylko 1810–12, 1817–25, 1919–22; **brak 1899–1900** | — |
| 29.12 14:02–14:08 | GenBaza (Chrome właściciela) | Niekrasów 1899 (AP_Sandomierz-24) | spis archiwów, zespół, rocznik, skorowidz (pliki 036–037), akt (plik 026) | **akt 102/1899 odczytany**; Geneteka go nie ma | `badania/skany/1899-niekrasow-U-102-karol-roman-szlezyngier.md` |
| 29.12 14:12 | S | świętokrzyskie, wszystkie | Szlezengier (niedokładne) 1880–1895 | 7; brak ślubu z Kowalską; Franciszek z Wąchocka (syn Józefa i Józefy Sarzyńskiej) żeni się 1882 i 1890 z innymi, raczej inna osoba | `wyniki/S-13sk-wszystkie-szlezengier-1880-1895.json` |
| 29.12 14:13–14:24 | GenBaza (Chrome właściciela) | Staszów 1890–1892 (AP_Sandomierz-24) | rocznik, skorowidze ślubów | 1892 (55 par, skany 106–107) i 1891 (61 par, skany 145–146): **brak Szlezyngiera**; 1890: skorowidz ślubów nie znaleziony (skany 137–139 to zgony) | — |
| 29.12 14:25–14:31 | GenBaza (Chrome właściciela) | Osiek 1891–1892 | rocznik, skorowidze ślubów | 1892 (36 par, skan 041) i 1891 (30 par, skan 047): **brak Szlezyngiera** | — |
| 29.12 14:32 | GenBaza (Chrome właściciela) | Niekrasów, spis lat | — | karta w Chrome przestała odpowiadać (3 próby), przerwane; Niekrasów 1888–1892 niesprawdzony | — |
| 29.12 14:37 | GenBaza (Chrome właściciela) | Niekrasów, spis lat | — | Chrome nie odpowiada (także na example.com), problem po stronie przeglądarki; przerwane | — |
| 29.12 14:43 | B | mazowieckie, wszystkie | Budzyński + Niewiadomska 1895–1915 | 8: **Józefa 1906 akt 4 Lekowo**; rodzeństwo Józef 1896/97, Marianna 1899, Elżbieta 1901, Aleksandra 1903, Władysława 1908, Stanisław 1910, Władysław 1912 (wszyscy Regimin) | `wyniki/B-07mz-wszystkie-budzynski-niewiadomska-1895-1915.json` |
| 29.12 14:45 | D | mazowieckie, wszystkie | Budzyńska Feliksa 1906–1925 | 10; **Feliksa z Niewiadomskich zm. 1920, akt 53, Regimin, 56 l., córka Szymona i Marianny**; zgony dzieci 1910, 1910, 1914 i Janiny Żylak 1925 (35 l.) | `wyniki/D-07mz-wszystkie-budzynska-feliksa-1906-1925.json` |
| 29.12 14:50 | S | mazowieckie, wszystkie | Budzyński + Niewiadomska 1880–1895 | 4; **ślub Józefa Budzyńskiego (syn Józefa i Ludwiki Pawłowskiej) i Feliksy Niewiadomskiej (córka Szymona i Marianny Iwońskiej), Ciechanów 1882, akt 65, Niechodzin**; 3 wpisy z Trębek/Dobrzykowa to inna rodzina | `wyniki/S-07mz-wszystkie-budzynski-niewiadomska-1880-1895.json` |
| 29.12 14:55 | B | mazowieckie, wszystkie | Niewiadomska Feliksa 1858–1868 | 1: **Feliksa, córka Szymona i Marianny Iwońskiej, Ciechanów 1865, akt 4, Niechodzin** | `wyniki/B-07mz-wszystkie-niewiadomska-feliksa-1858-1868.json` |
| 29.12 15:01 | B | mazowieckie, wszystkie | Budzyński + Pawłowska 1845–1866 | 3: **Józef 1859, akt 2, Lekowo, Klice, „pogrobowiec”**; Julian 1850 i Jan 1852, Sulerzyż (Chotum), ci sami rodzice | `wyniki/B-07mz-wszystkie-budzynski-pawlowska-1845-1866.json` |
| 29.12 15:03 | D | mazowieckie, wszystkie | Budzyński Józef 1855–1860 | 2, żaden nie pasuje (Kiczki, dziecko 6 tyg.; Woźniki); zgonu Józefa st. brak w indeksie | — |
| 29.12 15:05 | S | mazowieckie, wszystkie | Budzyński Józef + Pawłowska 1825–1858 | 0 | — |
| 29.12 15:07 | S | mazowieckie, wszystkie | Budzyńska Ludwika 1858–1875 (powtórny ślub wdowy) | 2 panny (Kraszewo 1859, Mława 1868), żadna nie pasuje | — |
| 29.12 15:09 | D | mazowieckie, wszystkie | Budzyńska Ludwika 1858–1915 | 4, żaden nie pasuje (Mława, Mińsk Maz., Trębki) | — |
| 29.12 15:11 | S | mazowieckie, wszystkie | Niewiadomski Szymon 1830–1880 | 5; **Szymon Niewiadomski (Józef, Józefa Olszewska) + Marianna Iwińska (Jan, Franciszka), Ciechanów 1860, akt 14, Niechodzin**; reszta to inne osoby | `wyniki/S-07mz-wszystkie-niewiadomski-szymon-1830-1880.json` |
| 29.12 15:13 | B | mazowieckie, wszystkie | Niewiadomski + Olszewska 1815–1845 | 3; **Szymon Józef ur. 24.03.1839, Ciechanów, akt 48, Ujazdówek** (z sumariusza); reszta to inne rodziny | `wyniki/B-07mz-wszystkie-niewiadomski-olszewska-1815-1845.json` |
| 29.12 15:15 | S | mazowieckie, wszystkie | Niewiadomski Józef + Olszewska 1810–1839 | 0 | — |
| 29.12 15:17 | B | mazowieckie, wszystkie | Iwińska Marianna 1825–1845 | 35; **Marianna Anna ur. 28.07.1839, Ciechanów, akt 110, Niechodzin, rodzice Jan i Franciszka Dyfer**; reszta to inne rodziny | `wyniki/B-07mz-wszystkie-iwinska-marianna-1825-1845.json` |
| 29.12 15:19 | S | mazowieckie, wszystkie | Iwiński Jan + Dyfer 1810–1839 | 0 | — |
| 29.12 15:21 | D | mazowieckie, wszystkie | Niewiadomski Szymon 1865–1925 | 8; **1866 akt 58 Ciechanów, Niechodzin (bez wieku) – możliwy zgon ojca Feliksy**; 1899 akt 243 Józefa Szelkowska (Szymon, Marianna), Ciechanów – możliwa siostra | `wyniki/D-07mz-wszystkie-niewiadomski-szymon-1865-1925.json` |
| 29.12 15:23 | S | mazowieckie, wszystkie | Niewiadomska Marianna 1866–1885 | 50 (obcięte do 1873); **1871 akt 28 Ciechanów, Niechodzin: Antoni Kaczorowski + Marianna Niewiadomska z d. Iwińska (Jan, Franciszka Bazylak)** – powtórny ślub wdowy | `wyniki/S-07mz-wszystkie-niewiadomska-marianna-1866-1885.json` |
| 29.12 15:25 | D | mazowieckie, wszystkie | Kaczorowska Marianna 1871–1925 | 51 (obcięte); w pierwszych 50 brak Ciechanowa/Niechodzina; zgonu Marianny nie ustalono | — |
| 29.12 15:27 | D | mazowieckie, wszystkie | Budzyński Józef 1925–1960 | 20; zgonu Józefa (ur. 1859) brak; Lekowo 1927 akt 84: Karol, syn Józefa i Bronisławy Kosińskiej (Regimin) – raczej rodzina syna Józefa (ur. 1896), nie dodany | — |
| 29.12 15:36 | S | łódzkie, wszystkie | Szlezyngier + Kowalska | 1: Kobiele Wielkie 1858 (Adrysiak + Bronisława Szlezyngier) – nie dotyczy | — |
| 29.12 15:38 | S | Warszawa, wszystkie | Szlezyngier + Kowalska | 1: **Janina Marta Szlezyngier (Franciszek, Cecylia Kowalska) + Bolesław Leon Paluchowski, Warszawa-Mokotów św. Michał 1943, akt 278** | `wyniki/S-71wa-szlezyngier-kowalska.json` |
| 29.12 15:40 | D | mazowieckie, wszystkie | Szlezyngier + Kowalska | 3: **Cecylia z Kowalskich zm. 17.09.1931 Radom NMP akt 161 (rodzice Jakub, Marianna Orlicka)**; **Karol Roman zm. 27.08.1945 Radom św. Jan akt 654**; Antonina zm. 02.10.1912 Radom św. Jan akt 830 | `wyniki/D-07mz-szlezyngier-kowalska.json` |
| 29.12 15:42 | D | świętokrzyskie, wszystkie | Szlezyngier + Kowalska | 1: **Antoni zm. 31.08.1905, Osiek akt 95, Suchowola** (ur. 16.01.1905) | — |
| 29.12 15:44 | B | świętokrzyskie, wszystkie | Kowalska Cecylia + Orlicka 1855–1872 | 0 | — |
| 29.12 15:46 | B | mazowieckie, wszystkie | Kowalska Cecylia + Orlicka 1855–1872 | 1: **Cecylia Waleria ur. 06.11.1866, Zakrzew akt 67, Oblas** | `wyniki/B-07mz-kowalska-cecylia-orlicka-1855-1872.json` |
| 29.12 15:48 | S | mazowieckie, wszystkie | Szlezyngier + Kowalska | 5: cztery znane (Radom 1916, 1918, 1926, Lekowo 1925) + Szydłowiec 1911 (inna rodzina); ślubu Franciszka i Cecylii brak | — |
| 29.12 15:50 | S | mazowieckie, wszystkie | Kowalska Cecylia 1883–1893 | 9, żaden z Szlezyngierem ani z rodzicami Jakub/Orlicka; ślubu nie ma w indeksie (Zakrzew za te lata prawdopodobnie nieindeksowany) | — |
| 29.12 15:52 | B | mazowieckie, wszystkie | Szlezyngier Franciszek 1855–1872 | 0 | — |
| 29.12 15:54 | B | świętokrzyskie, wszystkie | Szlezengier Franciszek 1850–1872 | 0 | — |
| 29.12 15:56 | D | mazowieckie, wszystkie | Szlezyngier Franciszek | 7: **Franciszek zm. 20.05.1933 Radom NMP akt 110, syn Józefa i Marianny Stadnickiej** (kandydat; ta sama parafia co zgon Cecylii 1931); reszta to inne rodziny (Solec, Szydłowiec, Radom 1909 Stanisław s. Franciszka i Marianny) | `wyniki/D-07mz-szlezyngier-franciszek.json` |
| 29.12 15:58 | B | mazowieckie, wszystkie | Szlezyngier + Stadnicka | 0 | — |
| 29.12 16:00 | B | świętokrzyskie, wszystkie | Szlezengier + Stadnicka | 0 | — |
| 29.12 16:02 | S | świętokrzyskie, wszystkie | Szlezengier Józef + Stadnicka | 0 | — |
| 29.12 16:17 | B | Białoruś, wszystkie | Tukalski | 50+ (obcięte, 1731–1823): głównie Zelwa (mieszczanie, „pracowici”), Słonim, Wołkowysk; w Zelwie Mateusz Tukalski + Agata, dzieci 1797–1802 (żył po 1796, więc raczej nie nasz Mateusz); brak Nielubowiczów i okolic Pińska | — |
| 29.12 16:19 | B | Białoruś, wszystkie | Nielubowicz | 50+ (obcięte, 1743–1839): szlachta z okolic Słonima, Różany, Dereczyna, Porozowa (Mizgiery, Dzieszkowce); żadnego Tukalskiego, nic z Pińska | — |
| 29.12 16:21 | B | Białoruś, wszystkie | Tukalski + Jurkowska | 0 (parafia Pińsk jest w Genetece) | — |
| 29.12 16:23 | B | Ukraina, wszystkie | Tukalski | 50+ (obcięte): wyszukiwanie niedokładne łapie „Tukało” z Niżniowa (Galicja, gr.-kat.); nic z Polesia | — |
| 29.12 16:25 | B | Białoruś, wszystkie | Tukalski 1830–1915, dokładne | 37: tylko Zelwa, Słonim, Różana, Międzyrzecz (rodziny mieszczańskie); żadnego wpisu z Pińska, żadnego Stanisława ok. 1860–1880 z ojcem Władysławem | — |
| 29.12 16:27 | D | Białoruś, wszystkie | Tukalski 1850–1945, dokładne | 17: tylko Słonim, Zelwa, Międzyrzecz; nic z Pińska | — |
| 29.12 16:29 | B | Białoruś, wszystkie | Skorsak | 1 (Skorszyn, Wasiliszki 1881 – nie nasz) | — |
| 29.12 18:22 | D | lubelskie, wszystkie | Tukalski 1909–1913 | 0 | `wyniki/D-03lb-wszystkie-tukalski-1909-1913.json` |
| 29.12 18:24 | D | lubelskie, wszystkie | Nielubowicz 1909–1913 | 0 (Łuków: zgony zindeksowane tylko do 1830 i 1866–68, wg Katalogu Zasobów Metrykalnych) | `wyniki/D-03lb-wszystkie-nielubowicz-1909-1913.json` |
| 29.12 18:26 | D | Łuków (rid zgonów 1966) | próba (Kowalski 1905–1915) | 0, czyli lata 1905–1915 nie są w indeksie; rid parafii Łuków: U 1998, M 656, Z 1966 | — |
| 29.12 18:27–18:39 | skany | metryki, Łuków 1911 Z (zespół 601) | skorowidz SkZ-02/03, akty 85–92, 117–140 | **brak aktu Stanisława** (szczegóły: `../skany/1911-lukow-Z-brak-tukalski.md`) | — |
| 29.12 19:57 | D | Warszawa, wszystkie | Tukalski 1905–1912 | 5; **1909 akt 575 św. Aleksander: Jan Antoni Tukalski-Nielubowicz, syn Benedykta i Pauliny O'Bryn, 82 l., żona Leokadia Mogilnicka**; **1911 akt 187 św. Aleksander: Leokadia z Mogielnickich (Jan, Julia Wereszczaka), wdowa, 71 l.**; reszta to Tukałło/Tukalewska | `wyniki/D-71wa-wszystkie-tukalski-1905-1912.json` |
| 29.12 19:58–20:04 | skany | metryki, Warszawa św. Aleksander (zespół 9214d), Z 1909 i 1911 | pliki 574-579 i 184-189 | oba akty odczytane: `../skany/1909-warszawa-Z-575-jan-tukalski.md` | — |
| 29.12 20:30 | se | podsumowanie | Tukalski + Mogilnicka | tylko Warszawa zgony 2 (znane akty 1909, 1911); ślubu Jana i Leokadii brak | — |
| 29.12 20:32 | se | podsumowanie | Nielubowicz + Mogilnicka | to samo: Warszawa zgony 2 | — |
| 29.12 20:34 | B | Warszawa, wszystkie | Tukalski 1850–1900 | 3 (Adam Wiktor 1861, Konstanty Antoni 1882, Baraniecki/Tukałło 1886) – nie nasi | — |
| 29.12 20:36 | B | Białoruś, wszystkie | Nielubowicz 1840–1900 | 23; **1898 akt 26 Pińsk: Sylwia Maria Tukalska-Nielubowicz, ojciec Stanisław, matka Anna Korsak, szlachta**; pozostałe – inne gałęzie (Słonim, Porozów) | `wyniki/B-22br-wszystkie-nielubowicz-1840-1900.json` |
| 29.12 20:38 | B | Białoruś, wszystkie | Nielubowicz 1901–1930 | 1 (Czesław 1914, Kamieniec Litewski, rodzice Kazimierz Jan i Wanda Troczewska) – nie nasz | — |
| 29.12 20:40 | S | Białoruś, wszystkie | Nielubowicz 1820–1930 | 39, żaden Tukalski ani Pińsk | — |
| 29.12 20:42 | se | podsumowanie | Mogilnicka + Wereszczaka | tylko Warszawa zgony 1 (akt Leokadii) | — |
| 29.12 20:44 | B | Białoruś, wszystkie | Tukalski 1820–1930 | 157 (pierwsza strona: Tukalscy z Zelwy, Słonimia, Różany) – nie nasi | — |
| 29.12 20:46 | B | Pińsk (rid 12041) | Tukalski 1800–1930 | tylko Sylwia 1898 | — |
| 29.12 20:48 | S | Pińsk (rid 12041) | Tukalski | ten sam wiersz urodzeń; Pińsk ma w Genetece tylko urodzenia | — |
| 29.12 22:03–22:08 | S | mazowieckie, wszystkie | Józef Kucharski + Marianna 1925–1945 (3 strony) | 124; pary: Kozienice 17/1929, Stromiec 36/1929, Sanniki 5/1929 – żadna z Radomia | `wyniki/S-07mz-kucharski-sikora-1920-1945-kandydaci.md` |
| 29.12 22:09 | S | mazowieckie, wszystkie | Stanisław Sikora + Stanisława 1920–1945 (rpp1=100) | strona pusta (zły offset) – zapytanie stracone | — |
| 29.12 22:11 | S | mazowieckie, wszystkie | Stanisław Sikora + Stanisława 1920–1945 | 31, brak pary | jw. |
| 29.12 22:13 | se | podsumowanie | Firniss | opolskie U6 Z1; śląskie U11 Z12 M6; mazowieckie 0 | jw. |
| 29.12 22:15 | A (=U) | śląskie, wszystkie | Firniss | 11 urodzeń: Królewska Huta 1900–1907, Katowice, Gliwice, Zabrze | jw. |
| 29.12 22:17 | S | śląskie, wszystkie | Firniss | 6: m.in. Johann Firniss × Olga Murrmann 1901, Martha × Max Mück 1903 (Królewska Huta) | jw. |
| 29.12 22:19 | se | podsumowanie | Milewski + Firniss | 0 | — |
| 29.12 22:21 | D | śląskie, wszystkie | Firniss | 12, Jadwigi brak | jw. |
| 29.12 22:29 | S | śląskie, wszystkie | Milewski Stefan 1890–1945 | 2; Sosnowiec-Pogoń 57/1922: Stefan × Marianna Dziechciarz (inna żona) – niepowiązany | — |
| 29.12 22:31 | S | śląskie, wszystkie | Milewski + panna młoda Jadwiga | brak | — |
| 29.12 22:33 | B | śląskie, wszystkie | Milewska Maria 1895–1930 | 154 luźnych; na 1. stronie brak dziecka Stefana i Jadwigi | — |
| 29.12 22:35 | B | śląskie, wszystkie | Milewska (dokładnie) 1900–1930 | 52, brak dziecka Stefana | — |
| 29.12 22:37 | B | mazowieckie, wszystkie | Milewska Maria (dokładnie) 1900–1930 | 495; pierwsze 50 bez ojca Stefana | — |
| 29.12 22:39 | B | mazowieckie, wszystkie | Milewski Stefan + Jadwiga | 0 | — |
| 29.12 22:41 | B | śląskie, wszystkie | Milewski Stefan + Jadwiga 1880–1930 | brak danych | — |
| 29.12 22:44 | B | śląskie, wszystkie | Milewski Stefan 1860–1910 | 7, żaden Stefan Milewski | — |
| 29.12 22:46 | se | podsumowanie | Firnis | te same liczby co Firniss (opolskie U6 Z1; śląskie U11 Z12 M6) | — |
| 29.12 22:48 | S | mazowieckie, wszystkie | Kowalski Jakub + Orlicka 1835–1866 | **Lewiczyn 1859/9 (Grotów Dolny): Jakub (Jan, Józefa Rupińska) × Marianna Orlicka (Szymon, Ludwika Krawendowska)** – w indeksie „Kowal” | — |
| 29.12 22:50 | B | mazowieckie, wszystkie | (puste nazwisko) | zapytanie stracone | — |
| 29.12 22:52 | B | mazowieckie, wszystkie | Kowal + Orlicka 1859–1885 | 29; dzieci Jakuba i Marianny: Jan Wincenty 1861 Jasieniec 16 (Kociszew), Marcel Rafał 1862 Tczów 144, Bronisława Tekla 1865 Odechów 101, Cecylia Waleria 1866 Zakrzew 67, Józef Wacław 1869 Zakrzew 50 | — |
| 29.12 22:52–23:01 | skany | metryki, Jasieniec 1861 U, Lewiczyn 1859 M, 1838 U, 1832 M | akty 16, 9, 34, 27 | odczytane: `../skany/1861-jasieniec-U-16-kowalski-orlicka.md` i trzy następne | — |
| 29.12 22:54 | S | mazowieckie, wszystkie | Kowal Jakub + Orlicka Marianna 1855–1862 | 1 (data 06.11.1859, Grotów Dolny) | — |
| 29.12 22:58 | S | mazowieckie, wszystkie | Orlicki Szymon + Krawendowska 1820–1845 | brak danych | — |
| 29.12 23:00 | B | mazowieckie, wszystkie | Kowalski + Rupińska 1825–1860 | Jakub 1838/34 Boruty i rodzeństwo: Józef 1841, Marianna 1850, Antonina 1853, Paweł 1855, Antoni Teofil 1858 | — |
| 29.12 23:02 | S | mazowieckie, wszystkie | Kowalski Jan + Rupińska Józefa 1828–1840 | **Lewiczyn 1832/27 (Widów)**: rodzice Błażej i Marianna Trynkos; Walenty i Karolina Dadatek | — |
| 29.12 23:04 | B | mazowieckie, wszystkie | Orlicki + Krawendowska | brak danych | — |
| 29.12 23:06 | se | podsumowanie | Orlicki + Krawendowska | tylko ślub 1859 w mazowieckim | — |
| 29.12 23:08 | se | podsumowanie | Cielniak + Wojtala | mazowieckie U2 Z2 M2, Warszawa M1 | — |
| 29.12 23:09 | S | mazowieckie, wszystkie | Cielniak + Wojtala | 2: **Radom św. Jan 41/1898 (02.02.1898): Grzegorz (Urban, Józefa Drozd) × Maryanna Wojtal (Józef, Agnieszka Piątek)**; Wierzbica 21/1919 (znany) | — |
| 29.12 23:10 | B | mazowieckie, wszystkie | Cielniak + Wojtala | 2: **Jan ur. 05.11.1898, Radom św. Jan 1266**; Aleksander ur. 12.12.1904 (1570/1904) | — |
| 29.12 23:13 | D | mazowieckie, wszystkie | Cielniak + Wojtala | 2: Aleksander zm. 02.02.1906 (Radom św. Jan 60); Jan zm. 1938 Wierzbica 16 (znany) | — |
| 29.12 23:17 | B | mazowieckie, wszystkie | Cielniak + Drozd | 3: Walenty 1867 (Lisów, Kruszyny), Wojciech 1881 i Józef 1882 (Lisów, Bierwce) – dzieci Urbana i Józefy | — |
| 29.12 23:19 | S | mazowieckie, wszystkie | Cielniak Urban + Drozd | 2 (Urban jako ojciec): ślub Grzegorza 1898 Radom; Stanisław × Barbara Jańczyk, Lisów 7/1900 (Bierwce) | — |
| 29.12 23:21–23:23 | B | mazowieckie, wszystkie | Cielniak 1855–1880 (2 strony) | 67; Grzegorza brak | — |
| 29.12 23:25 | S | mazowieckie, wszystkie | Cielniak Urban 1845–1880 | **Goryń 1/1866: Urban (Błażej, Franciszka) × Józefa Dróźdź (Stanisław, Agnieszka Ciołek)** | — |
| 29.12 23:27 | B | mazowieckie, wszystkie | Cielniak Urban | 7: **Urban ur. 11.05.1841 Bierwce (Goryń 22, Błażej i Franciszka Górka)**; dzieci z Józefą: 1867, 1881, 1882, Agnieszka 1886 (Godzisz); z Franciszką Maj: 1894, 1895 | — |
| 29.12 23:29 | B | mazowieckie, wszystkie | (puste nazwisko: Grzegorz + Drozd) | zapytanie stracone | — |
| 29.12 23:31 | B | mazowieckie, wszystkie | Celniak 1865–1885 | 6, nie nasi | — |
| 29.12 23:33 | D | mazowieckie, wszystkie | Cielniak 1866–1945 (strona 1 z 4) | Apolonia (Urban, Józefa Drozd) zm. 1877 Lisów, 1 rok; **Wojciech „Cielnik” (Urban, Józefa) zm. 24.12.1879 Radom św. Jan**; Wojciech zm. 1881 Lisów | — |
| 29.12 23:35 | B | mazowieckie, wszystkie | Cielnik 1866–1885 | 52 (to samo co Cielniak), Grzegorza brak | — |
| 29.12 23:36 | skan | FamilySearch, Wierzbica Z 1939 | akt 120 | **Grzegorz, 66 l., syn Urbana i Józefy z Drożdżów, wdowa Eleonora z Mierzwów** – `../skany/1939-wierzbica-Z-120-grzegorz-cielniak.md` | — |
| 29.12 23:37 | B | mazowieckie, wszystkie | Wojtal + Piątek | 4, nie nasi | — |
| 29.12 23:39 | B | mazowieckie, wszystkie | Wojtal Józef + Agnieszka 1855–1895 | 1: Marianna ur. 1869 Bukówno 22 (Młodynie), matka Agnieszka „Pentka” – kandydatka | — |
| 29.12 23:41 | B | mazowieckie, wszystkie | Wojtal + Pentka | to samo 1 | — |
| 29.12 23:43 | S | mazowieckie, wszystkie | Wojtal Józef + Agnieszka 1845–1875 | 1, nie ten (Bąk × Chmielewska, Bukówno 1865) | — |
| 29.12 23:43–23:46 | skany | metryki, Kowala 1893 M (0143d) i Odechów 1865 Z (0149d) | akty 41 i 23 | **Karolina z Siwirskich Klimer, 63 l., wdowa po Romanie zm. 22.03.1865; Roman Klimer, młynarz, 38 l., zm. 22.03.1865 Kowalków** – `../skany/1893-kowala-M-41-jablonski-klimer.md`, `../skany/1865-odechow-Z-23-roman-klimer.md` | — |
| 29.12 23:45 | D | mazowieckie, wszystkie | Klimer Roman 1855–1875 | 3: Antonina (Roman, Karolina Siewierska) zm. 1862 Wielgie; **Roman zm. 22.03.1865 Odechów 23**; Katarzyna zm. 1865 | — |
| 29.12 23:47 | S | mazowieckie, wszystkie | Klimer Roman 1840–1865 | brak danych | — |
| 29.12 23:49 | B | mazowieckie, wszystkie | Klimer + Siwierska | 3: Jan 1853 Iłża (Seredzice Bliższe), Antonina 1856 Iłża, Katarzyna 1864 Odechów (Kowalków) | — |
| 29.12 23:51 | B | mazowieckie, wszystkie | Klimer Roman 1818–1835 | brak danych | — |
| 29.12 23:53 | B | mazowieckie, wszystkie | Siwierski + Dębska | 1, nie nasi | — |
| 29.12 23:55 | S | mazowieckie, wszystkie | Bieniek Dominik + Magdalena 1845–1875 | brak danych | — |
| 29.12 23:58 | skan | metryki, Wierzbica 1861 U (0170d), skorowidz SkU-01/SkU-02 | Klimer | brak Klimera w skorowidzu (142 akty z 1861) – Feliks urodził się raczej w innym roku lub innej parafii; w skanach Wierzbicy brak lat 1866–1871 | — |
| 30.12 08:25–08:40 | skany | Szukajwarchiwach, AP Radom 58/156/0/1/81 (Radom św. Jan 1898, skan 281) i 58/128/0/1/51 (Bukówno 1869, skan 8) | śluby 41/1898, urodzenia 22/1869 | **Marianna Wojtal, 28 l., ur. Młodynie (par. Bukówno); Grzegorz Cielniak ur. Wierzchowiny (par. Goryń), 24 l.; akt 1869 potwierdza Mariannę** – `../skany/1898-radom-jan-M-41-cielniak-wojtal.md`, `../skany/1869-bukowno-U-22-marianna-wojtal.md` | — |
| 30.12 08:50–09:05 | skany | Szukajwarchiwach, AP Radom 58/132/0/1/49 (Goryń 1873), skorowidz skan 14, akt skan 5 | urodzenia 11/1873 | **Grzegorz Cielniak ur. 22 II (6 III) 1873 Wierzchowiny, syn Urbana i Józefy z Drozdów** – `../skany/1873-goryn-U-11-grzegorz-cielniak.md`; w Genetece Goryń 1873 nie jest zindeksowany | — |
| 30.12 09:10–09:25 | skany | Szukajwarchiwach, AP Radom 58/128/0/1/46–50 (Bukówno 1864–1868, jednostki 2925965–2925969) | skorowidze ślubów 1864 (16 aktów), 1865 (ok. 19), 1866 (7), 1867 (6), 1868 (5) | **brak ślubu Józefa Wojtala** – ślub był zapewne w parafii panny młodej (Agnieszki Pentki/Piątek), nieznanej; w 1867 r. „Jaworski Walenty z Maryanną W…(?)” – nie sprawdzany | — |
| 30.12 08:52 | S | mazowieckie | Siwierska Karolina 1844–1860 | 2: **Romuald Klimer × Karolina Siewierska, Krzyżanowice 6/1844** (27.11.1844, Trupienie; on ur. Tymienica 22/1825 Ciepielów, ona ur. Pakosław 206/1828 Iłża; rodzice Karol i Marianna Wietrzyńska / Franciszek i Petronela Nobis) – skan FamilySearch odczytany, porcja 44; Jan Bobrowski × Karolina Siewierska, Iłża 18/1854 (córka Szymona – inna osoba) | — |
| 30.12 09:10 | B | mazowieckie | Klimer 1815–1835 | 8: **Romuald 22/1825 Ciepielów** (05.02.1825 Tymienica, Karól i Maryanna Wietrzyńska); **Karolina 1819 Odechów** (01.11.1819 Borów, ci sami rodzice); reszta obca | — |
| 30.12 08:57 | S | mazowieckie | Klimer 1795–1830 | 8: brak ślubu Karola z Wietrzyńską; **Karol Klimer × Elżbieta Lakierowicz, Borów (Odechów) 25.01.1809** (nie łączę); Marianna Klimer × Szymon Gąsiorowski 1802 Borów, ta sama jako wdowa × Józef Wietrzyński 1815 Borów | — |
| 30.12 08:59 | S | mazowieckie | Wietrzyńska 1805–1825 | 17: Wietrzyńscy w Tymienicy (Ciepielów) i Zajączkowie (Chotcza); brak Klimera | — |
| 30.12 09:01 | Z | mazowieckie | Klimer 1809–1880 | 23: **Anna, c. Karola i Maryanny Wietrzyńskiej, zm. 19.04.1825 Tymienica (Ciepielów 32)**; **Józefa, c. Romana i Karoliny, zm. 14.07.1852 Seredzice Bliższe (Iłża 171)**; **Marianna, wdowa, 90 l., zm. 25.05.1879 Wójtowski Młyn (Iłża 250)** – kandydatka na Maryannę; Rozalia c. Karola zm. 1809 Borów; zgonu Karola brak – porcja 45 | — |
| 30.12 09:25 | skan | FamilySearch, Iłża Deaths 1874–1883, obraz 464 (Szukajwarchiwach 58/441/0/1/4 = j. 2965259 bez skanów) | Z 250/1879 Marianna Klimerowa | wdowa, uboga, 90 l., rodzice nieznani, **męża brak** – tożsamość z Maryanną Wietrzyńską nierozstrzygnięta (porcja 46) | — |
| 30.12 09:35 | skan | FamilySearch, Borów (par. Odechów) Marriages 1798–1830, obrazy 2–3 | Karol Klimer × Elżbieta Lakierowiczówna 25.01.1809 | Karol 22 l. kawaler, ona 25 l.; rodziców księga nie podaje; w Borowie 1809–1824 drugiego ślubu Karola brak; 1815 Marianna z Klimerów 1v. Gąsiorowska × Józef Wietrzyński; 1816 świadek Walenty Klimer (porcja 47) | — |
| 30.12 09:15 | skan | Szukajwarchiwach 58/128/0/1/25 Bukówno 1843 (j. 2925944), skorowidz skan 13, akt skan 3 | U 2/1843 Józef Wojtala | ur. 08.01.1843 Młodynie, syn Jana Wojtali, gospodarza, i Petroneli z Gajdów (20 l.); chrzestni Piotr Karasiński i Maryanna … (porcja 48) | — |
| 30.12 09:19 | B | mazowieckie | Siewierski + Nobis 1810–1840 | 7: dzieci Franciszka i Petroneli Nobis – Stanisław 1811 Iłża, Małgorzata 1813 Trupienie, Helena 1818 Łączany, Marianna 1820 Podgórki, Walenty 1823 Trupienie, Marianna 1826 Iłża, **Karolina 1828 Iłża 206** – matka Karoliny: Nobis (porcja 48) | — |
| 30.12 09:20–10:05 | skan | Metryki, Ciepielów (2842d) M 1810b–1818b, skorowidze SkM | Klimer (pan młody) | brak we wszystkich latach 1810–1818 (porcja 48) | — |
| 30.12 09:50 | skan | Szukajwarchiwach Bukówno 1840–1842 (j. 2925941–2925943), skorowidze ślubów | Wojtala × Gajda | brak; 1842 urodzenia: Jadwiga Wojtalówna (akt 30); 1841 ślub Wojciecha Gajdy, wdowca (porcja 49) | — |
| 30.12 09:58 | S | mazowieckie | Wojtala + Gajda 1825–1850 | 1: **Bukówno 3/1830 Jan Wojtal (Mateusz, Marta Lipiec) × Petronela Gajda (Jan, Franciszka Baczyńska)** → skan 17, j. 2925931 odczytany (porcja 49) | — |
| 30.12 10:01 | B | mazowieckie | Wojtal 1800–1820 | 107 (50 pierwszych): **Bukówno 5/1811 Jan, Mateusz, Marta Lipiec, Młodynie** → skany 10–11 j. 2925920 odczytane; też 1811/29 Petronela (Mikołaj, Justyna Urbańska), 1812/3 Paweł (Wawrzyniec, Agata Baczeńska) (porcja 50) | — |
| 30.12 10:03 | B | mazowieckie | Gajda, Petronela 1800–1820 | 9: **Bukówno 12/1810 Petronela, Jan, Franciszka Baczeńska** → skan 4 j. 2925920 odczytany (porcja 50) | — |
| 30.12 10:06 | S | mazowieckie | Kucharski Józef 1920–1945 | 122 (3 strony): Radom: fara 14/1922 Józef × Marianna Gałecka (odpada, ponowny ślub 1926), **Opieki NMP 176/1923 Józef Jan × Marianna Wachnicka** (kandydat); rodzice Józef × Marianna Szewczyk (Opieki NMP 1929–30) i Józef × Marianna Świtek (fara 1932–33) (porcja 51) | — |
| 30.12 10:13 | Z | mazowieckie | Kucharski Józef 1939–1960 | 43: **Radom Opieki NMP 16/1940 Józef (Józef, Marianna Kominek), Kiedrzyn** – kandydat; skan FS zastrzeżony (porcja 51) | — |
| 30.12 10:15 | S | mazowieckie | Kucharski + Kominek 1890–1945 | 1 (Babice 1899, niezwiązane) | — |
| 30.12 10:17 | Z | mazowieckie | Kucharski + Kominek 1890–1980 | 1: akt 16/1940 | — |
| 30.12 10:19 | S | mazowieckie | Kominek Marianna 1915–1945 | 66, bez Kucharskiego (1. strona) | — |
| 30.12 10:40 | skan | FamilySearch Radom Opieki NMP 1923, zdj. 424 | ślub 176/1923 Józef Jan Kucharski × Marianna Wachnicka | odczytany: 26.12.1923; on 23 l., ur. Warszawa (św. Trójca), syn Jana i Anieli Idzikowskiej; ona 24 l., par. Cerekiew (?) (porcja 52) | — |
| 30.12 10:39 | geneteka | S, Kucharski + Kominek, 1900–1945, świętokrzyskie / łódzkie | ślub Józefa z Marianną Kominek | brak (porcja 53) | — |
| 30.12 10:48 | geneteka | S, Kucharski, Radom Opieki NMP (rid 8418), 1925–1950 | zasięg indeksu | 15 wierszy, ostatni rok 1935 – śluby 1936–41 niezindeksowane (porcja 53) | — |
| 30.12 10:53 | geneteka | U, Kominek Marianna, 1895–1922, mazowieckie (3 strony) | urodzenie Marianny | kandydatka: Radom św. Jan 1328/1916, Tomaszów, rodzice Jan i Maryanna Zamolska (porcja 53) | — |
| 30.12 11:04 | geneteka | U, Wojtala, parafia Bukówno (rid 6175), 1800–1900 (2 strony) | rodzeństwo Jana i dzieci Jana | dzieci Mateusza i Marty Lipiec: Jan 1811, Wincenty 1814, Jakub 1816, Antoni 1817, Michał 1819, Marianna 1823; Jana i Petroneli Gajdy: Walenty 1840, Józef 1843, Grzegorz 1847 (porcja 54) | — |
| 30.12 11:08 | geneteka | Z, Wojtala Mateusz, 1811–1870 | zgon Mateusza | tylko jego dzieci (porcja 54) | — |
| 30.12 11:12 | geneteka | Z, Wojtala (dokładnie), 1819–1910 (3 strony) | zgony Mateusza, Marty, Jana, Petroneli | Marta Bukówno 4/1849 (skan potwierdza); pozostałych brak (porcja 54) | — |
| 30.12 11:22 | geneteka | S, Sikora Stanisław × Wójcik Stanisława, 1925–1945, mazowieckie | ślub rodziców Haliny | brak (porcja 55) | — |
| 30.12 11:24 | geneteka | S, Sikora × Wójcik, 1920–1950, mazowieckie | j.w. | 20 wierszy, żaden nie pasuje (porcja 55) | — |
| 30.12 11:26 | geneteka | S, Sikora Stanisław × Wójcik, 1920–1950, świętokrzyskie | j.w. | Cisów 5/1928 Stanisław Wójcik × Stanisława Sikora (odwrotnie) – niepowiązane (porcja 55) | — |
| 30.12 12:06 | geneteka | S, mazowieckie, Sobkowicz 1818–1835 (2 strony, 1. przejrzana) | drugi ślub Marty | **Bukówno 11/1826 Jan Sobkowicz (Wincenty, Małgorzata), wdowiec × Marta Wojtal z d. Lipiec (Sebastian, Agnieszka), wdowa, Młodynie** → skan 17, j. 2925927 odczytany (porcja 57) | — |
| 30.12 12:09 | geneteka | D, Bukówno (rid 6583), Wojtal 1819–1830 | zgon Mateusza | 6 wierszy (Mikołaj 1819, Wincenty 1823, Osmakiewiczowie 1823/1828, Józef 1829, Marianna 1830) – Mateusza brak (porcja 57) | — |
| 30.12 12:12–12:25 | skany | Szukajwarchiwach Bukówno 1823 (j. 2925924) skany 20 i 24; 1824 (j. 2925925) skan 13 | zgony 2/1823 i 14/1824, skorowidze zgonów 1823 i 1824 | **Mateusz Woytal zm. 6.11.1824 Młodynie nr 8, 46 (?) l., mąż Marty z Lipców (akt 14/1824)**; 14.02.1823 jeszcze żył (zgłasza zgon syna Wincentego) – ../skany/1824-bukowno-Z-14-mateusz-wojtal.md (porcja 57) | — |
| 30.12 12:19 | geneteka | D, Bukówno (rid 6583), Lipiec 1810–1849 | rodzice Marty | 28 wierszy; **1810/19 Sebastian Lipiec, Młodynie** → skan 9, j. 2925920 odczytany; Agnieszki brak (porcja 58) | — |
| 30.12 12:21 | geneteka | M, Bukówno (rid 5941), Lipiec 1810–1830 | rodzeństwo Marty | 8 wierszy; **1822/3 Michał Lipiec (Sebastian, Agnieszka) × Anna Kępińska** → skan 4, j. 2925923 odczytany, świadek Mateusz Woytal; 1827/5 Szczepan Lipiec × Zuzanna Gajda (siostra Petroneli) – ../skany/1810-bukowno-Z-19-sebastian-lipiec.md (porcja 58) | — |
| 30.12 13:25 | geneteka | D, Bukówno (rid 6583), imię Agnieszka, 1811–1821 | zgon Agnieszki Lipiec | 9 wierszy, dorosłe tylko 1819/18 Agnieszka Cubak (Czarnocin) i 1819/22 Agnieszka Oborska (Grotki); **brak jakichkolwiek wpisów z lat 1814–1818 i 1821** – luka w indeksie, do sprawdzenia na skanach | — |
| 30.12 13:42 | geneteka | D, mazowieckie, Sikora Marianna 1936–1938 | zgon Marianny z grobu Sikorów | 37 wierszy; **Radom św. Jan 769/1937, Kaptur, Szczepan i Zofia Ługowska** → skan 134, j. 29880461 odczytany: Marianna z Kaimów, 54 l., wdowa po Janie, zgłasza Stanisław Sikora ślusarz (porcja 62) | — |
| 30.12 13:44 | geneteka | S, mazowieckie, Sikora Jan × Kaim Marianna 1895–1930 | ślub rodziców Stanisława | 1 wiersz: **Cerekiew 37/1910 Jan Sikorski (Mikołaj, Tekla Nowakowska) × Marianna Kaim (Szczepan, Zofia Ługowska)** (porcja 62) | — |
| 30.12 13:46 | geneteka | U, mazowieckie, Sikora / matka Kaim 1910–1925 | urodzenie Stanisława | 3 wiersze, Radom św. Jan, Kaptur: Kazimiera 1255/1911, **Stanisław 51/1913**, Józefa 419/1915 (porcja 62) | — |
| 30.12 13:48 | geneteka | U, mazowieckie, Kaim / matka Ługowska 1870–1900 | urodzenie Marianny Kaim | 6 wierszy, Cerekiew: **Marianna 143/1885 Kierzków (Szczepan, Zofia)**, rodzeństwo 1888, 1891, 1895; Kończyce 1870, 1873 (Michał × Katarzyna Ługowska) (porcja 62) | — |
| 30.12 14:12–14:16 | skany | Szukajwarchiwach fara 1913 U (j. 7019197) skany 25, 13, 11 | akt 51/1913 | **Stanisław Sikora ur. 7.01.1913 Kaptur, ojciec Jan robotnik 24 l., matka Marianna z Kaimów 27 l., chrzestna Antonina Kaim** – ../skany/1885-1913-sikorowie-kaimowie.md (porcja 63) | — |
| 30.12 14:18–14:23 | skany | metryki, Cerekiew 0129d 1910 M (plik 37-40, SkM) | akt 37/1910 | w tej księdze akt 27 (pod numerem 37 w nazwie pliku) to Leszczyński × Kaczor, skorowidz 43 pozycje bez Sikorskiego – rozbieżność z księgą parafialną (porcja 63) | — |
| 30.12 14:23 | geneteka | S, mazowieckie, Sikorski Jan × Kaim 1900–1920 | link do skanu | 1 wiersz, Cerekiew 37/1910, link do FamilySearch → obraz 110 (Marriages 1907–1922) odczytany: **ślub 4.09.1910, Jan 21 l. ur. Kierzków, rodzice robotnicy z Kaptura; Marianna 24 l.** (porcja 63) | — |
| 30.12 14:28–14:30 | skany | Szukajwarchiwach Cerekiew 1885 (j. 2926123) skany 30, 52 | akt 143/1885 | **Marianna Kaim ur. 14.10.1885 Kierzków, ojciec Szczepan 25 l., matka Zofia z Ługowskich 19 l.** (porcja 63) | — |
| 30.12 14:31 | geneteka | U, mazowieckie, Kucharski Józef 1910–1911 | urodzenie Józefa (7.10.1910) | kandydaci w Radomiu: 1422/1910 (Franciszek × Waleria Hernik), 1556/1910 (Franciszek × Ludwika Szczęsna, Kiedrzyn), 556/1910 (Paweł × Agata Karpeta) (porcja 64) | — |
| 30.12 14:33–14:38 | skany | Szukajwarchiwach Radom fara U 1910 (j. 2930170) skany 276, 299 | akty 1422 i 1556 | **1422: ur. 7.10.1910, adnotacja „zm. Radom 1.05.1990, USC 893/1990” – to nasz Józef**; 1556: ur. 28.10.1910, zm. 1980 – inny (porcja 64) | — |
| 30.12 14:34 | geneteka | S, mazowieckie, Kucharski Franciszek × Hernik 1890–1912 | ślub rodziców Józefa | brak danych | — |
| 30.12 14:36–14:40 | geneteka | S, mazowieckie, Kucharski Franciszek 1885–1912 (str. 1–2 z 3) | ślub z Walerią | brak pary z Hernik; w Radomiu tylko 1891/187 (× Bujska) i 1901/94 (× Szczęsna) | — |
| 30.12 14:42 | geneteka | U, mazowieckie, Kucharski × Hernik 1895–1925 | rodzeństwo Józefa | Radom 415/1905 Stanisław, 989/1907 Zofia, 1422/1910 Józef, 476/1916 Antoni (porcja 64) | — |
| 30.12 14:44 | geneteka | S, mazowieckie, Hernik Waleria 1890–1915 | ślub Walerii | Radom 156/1893 Walerya Hernik × Jan Terlicki (Ludwik, Tekla Nosowska); **Radom 115/1913 Marianna Kucharska (Franciszek, Waleria Hernik) × Adam Kundys** | — |
| 30.12 14:46 | geneteka | U, mazowieckie, Kucharski × Hernik 1875–1894 | urodzenie Marianny | brak (tylko 1883 Dębnica, niezwiązane) | — |
| 30.12 14:47–14:49 | skany | Szukajwarchiwach Radom fara S+Z 1913 (j. 3407689) skany 35–36 | akt 115/1913 | **Marianna Kucharska 17 l., ur. i zam. w Radomiu, córka Franciszka i Walerii z Herników × Adam Kundys 26 l. z Trablic** (porcja 64) | — |
| 30.12 14:48 | geneteka | S, mazowieckie, Kucharski Franciszek × Terlicka 1893–1912 | ślub wdowy Terlickiej | brak danych | — |
| 30.12 14:50 | geneteka | U, mazowieckie, Kucharska Marianna 1894–1897 (str. 1) | urodzenie Marianny | brak w Radomiu na 1. stronie (wyniki do 1894) | — |
| 30.12 14:52 | geneteka | U, mazowieckie, Kucharski, matka Waleria 1885–1925 (str. 1) | dzieci Walerii | w Radomiu tylko Jaworska i inne – bez Hernik | — |
| 30.12 14:54–14:58 | geneteka | Z, mazowieckie, Kucharski Franciszek 1910–1950 (str. 1–3) | zgon Franciszka | **Radom św. Jan 584/1936 Franciszek (Józef, Magdalena Bocheńska)** | — |
| 30.12 14:59–15:00 | skany | Szukajwarchiwach Radom fara Z 1936 (j. 26426344) skany 97, 102–108 | akt 584/1936 | **zm. 24.10.1936 Radom ul. Mleczna, ur. 1865 par. Wsola(?), żona Walerja z Herników; zgłasza Józef Kucharski, giser** (porcja 64) | — |
| 30.12 15:01 | geneteka | U, mazowieckie, Kucharski × Bocheńska 1850–1885 | urodzenie Franciszka | brak danych | — |
| 30.12 15:03 | geneteka | S, mazowieckie, Kucharski Józef × Bocheńska 1835–1870 | ślub dziadków Józefa | brak danych | — |
| 30.12 15:05 | geneteka | U, mazowieckie, Kucharski Franciszek 1863–1867 | urodzenie Franciszka | 39 wierszy, żaden z ojcem Józefem – parafia Wsola chyba niezindeksowana | — |
| 30.12 15:07 | geneteka | U, mazowieckie, Hernik 1860–1900 (str. 1 z 12) | skąd Hernikowie | **parafia Wsola jest w Geneteka (1861–1862, bez numerów aktów), Hernikowie licznie we Wsoli (Lesiów, Wólka Lesiowska, Wielogóra), Jedlni, Błotnicy, Zakrzewie** – zgodne z „parafia Wsola” w akcie zgonu Franciszka | — |
| 30.12 15:09 | geneteka | U, mazowieckie, Hernik Waleria 1855–1885 | urodzenie Walerii | brak danych | — |
| 30.12 15:11 | geneteka | U, mazowieckie, Hernik Walerya 1855–1885 | urodzenie Walerii | brak danych | — |
| 30.12 15:13 | szukajwarchiwach | fara Radom U 1912 (jedn. 2930174), skany 97, 112, 118, 122–129 | urodzenie Marianny 7.04.1912 | akty 622–663 przejrzane: jedyna Marianna ur. 25.03/7.04.1912 to **634/1912 Maryanna Majerczak** (Glinice); 636 Adamczyk (†1997), 653 Maria Stanisława (†30.05.1995), 656 Wójciak (ur. 11.04) – odpadają (porcja 66) | — |
| 30.12 15:16 | geneteka | U, mazowieckie, Marczak 1900–1920 | odczyt nazwiska | 5128 (rozmyte), bez Radomia na 1. str. | — |
| 30.12 15:18 | geneteka | U, mazowieckie, Marczak Marianna 1912 | odczyt nazwiska | 73, str. 1 bez Radomia | — |
| 30.12 15:20 | geneteka | S, mazowieckie, Kucharski × Marczak 1925–1950 | ślub Józefa | brak tej pary | — |
| 30.12 15:23 | geneteka | U, mazowieckie, Marczak Marianna, ojciec Franciszek, 1912 | odczyt nazwiska | brak Radomia – odczyt „Marczak” błędny | — |
| 30.12 15:25 | geneteka | U, mazowieckie, Majerczak 1895–1925 (str. 1) | odczyt nazwiska | 379 (rozmyte); Radom 59/1895 Stanisława (Jan, Gałecka) | — |
| 30.12 15:27 | geneteka | U, mazowieckie, Majerczak, ojciec Franciszek, 1895–1925 | rodzeństwo Marianny | **Radom fara: Stanisława 633/1912 i Maryanna 634/1912 (bliźnięta, Glinice), Jadwiga 1121/1913 (Dzierzków), NN 9/1915, Wacław 821/1916 (matka „Antonina”), Stefania 419/1919 – rodzice Franciszek × Anna Wiśniewska** | — |
| 30.12 15:29 | geneteka | S, mazowieckie, Kucharski × Majerczak 1925–1950 | ślub Józefa | brak (tylko Majer/Kucharska, Kozienice) | — |
| 30.12 15:33 | szukajwarchiwach | lista jednostek zespołu 58/156 (fara Radom), str. 1–2 | śluby/urodzenia 1942 | **fara online kończy się na 1941** (duplikaty ślubów 1941 jedn. 39842702, alegata 1941 39842903); 1942 brak – akt ur. Ryszarda (1942) niedostępny (<100 lat) | — |
| 30.12 15:35 | geneteka | S, mazowieckie, Majerczak 1925–1950 (str. 1–2, 80 wierszy) | czy Marianna Majerczak wyszła za innego | brak ślubu Marianny Majerczak z kimkolwiek (Radom: Jan 1926, Mieczysław 1935 Opieki NMP; Helena 1936, 1939 jako matka) – kandydatura nie odpada | — |
| 30.12 15:39 | szukajwarchiwach | fara Radom śluby 1935 (jedn. 26422955), skorowidz skan 174, litera K | ślub Józefa | tylko Kucharski Aleks. Stan. × Wichowska; Józefa brak | — |
| 30.12 15:48 | D | Warszawa, wszystkie | Tukalski 1912–1945 | 5 – Tukałło, Cywińscy, Sommer, Orda; nic o Tukalskich-Nielubowiczach (Malwina, Kazimierz, Irena) | — |
| 30.12 15:50 | D | mazowieckie, wszystkie | Nielubowicz 1907–1945 | 0 (szukano Malwiny, Kazimierza, Ireny; Sylwia zm. 1911 w Milanówku?) | — |
| 30.12 15:52 | D | mazowieckie, wszystkie | Tukalski 1907–1945 | 2 – Karasiński (matka Tokałowska, Radom 1920), Tukałło (Pustelnik 1944); nie nasi | — |
| 30.12 20:41 | S | Warszawa, wszystkie | Chrzanowski Rafał 1905–1923 | 0 – ślubu z Martą T.-N. (św. Andrzej 1911) nie ma w indeksie | — |
| 30.12 20:44 | B | mazowieckie, wszystkie | Tukalska Marta 1880–1895 | 0 | — |
| 30.12 20:53 | S | mazowieckie, wszystkie | Chrzanowski Rafał 1905–1915 | 0 | — |
| 30.12 20:59 | S | lubelskie, wszystkie | Chrzanowski oraz Tukalska 1905–1915 | 0; parafii Leśna (Podlaska) w Genetece nie ma | — |
| 30.12 21:01 | S | lubelskie, wszystkie | Tukalska 1900–1925 | 0 | — |
| 30.12 21:08 | U | mazowieckie, wszystkie | Chrzanowski Rafał 1875–1895 | 0 | — |
| 30.12 21:10 | M | mazowieckie, wszystkie | Chrzanowski 1870–1925 | 2248 (za szeroko; ustalono id parafii) | — |
| 30.12 21:12 | U | Szyszki | Chrzanowski 1850–1930 | 38, włościanie ze Skaszewa i Włusek; brak Rafała i Mieczysława | — |
| 30.12 21:14 | M | Szyszki | Chrzanowski 1850–1935 | 13; brak ślubu 1911 | — |
| 30.12 21:18 | U | wielkopolskie, wszystkie | Chrzanowski + (błędnie „Mieczysław” w polu drugiego nazwiska) 1860–1900 | 0 (zapytanie źle zbudowane) | — |
| 30.12 21:20 | U | wielkopolskie, wszystkie | Chrzanowski Rafał 1860–1895 | 0 | — |
| 30.12 21:47 | D | Warszawa, wszystkie | Nielubowicz 1912–1945 | 9 – Wacław 1920, Stefan 1923 (św. Barbara, bez rodziców), Kazimierz Jan 1929 (syn Władysława i Sabiny Jahołowskiej), Mirbach 1935, Ochota 1941 itd.; brak Aleksandra T.-N. ani nikogo z linii pińskiej | — |
| 30.12 23:10 | S | mazowieckie, wszystkie | Kucharski Józef × Majewska 1850–1870 | **Wsola 12/1862: Józef (Piotr, Petronella Stróżka) × Katarzyna Majewska (Józef, Katarzyna Przychodzień)** – skan odczytany | — |
| 30.12 23:13 | U | mazowieckie, wszystkie | Kucharski + matka Stróżka 1815–1850 | 0 (urodzenia Wsoli nieindeksowane) | — |
| 30.12 23:15 | S | mazowieckie, wszystkie | Kucharski Piotr + Petronela 1810–1845 | **Wsola 9/1826: Piotr (Kajetan, Klara) × Petronella Struszcz (Maciej, Jadwiga)** – skan odczytany | — |
| 30.12 23:17 | U | mazowieckie, wszystkie | Kucharski + matka Struszcz 1826–1850 | 0 | — |
| 30.12 23:19 | S | mazowieckie, wszystkie | Kucharski Kajetan 1780–1830 | Wsola 1793: Kajetan × Klara Wójcik; Wsola 1/1811 Anna Kucharska (Kajetan, Klara Wójcik) × Wawrzyniec Szczepański; Wsola 26/1813 Kajetan × Franciszka Szczepańska, 8/1816 Kajetan × Tekla Król (inni Kajetanowie – Klara żyła w 1826) | — |
| 31.12 09:51 | D | mazowieckie, wszystkie | Kucharski 1795–1862 | 2673 – za szeroko | — |
| 31.12 09:53 | D | mazowieckie, wszystkie | Kucharski Piotr 1826–1862 | 54, żadnego z Wsoli – zgony Wsoli nieindeksowane | — |
| 31.12 10:32–10:52 | U, S | Wsola (5759, 5760) | Kucharski 1794–1872 / 1815–1868 | dzieci Piotra, śluby 20/1864 i 14/1866; Magdalena Bocheńska ur. 1853 Lesiów | `U-wsola-kucharski-1794-1872.md`, `S-wsola-kucharski-1815-1868.md` |
| 31.12 ~11:20 | S | Wierzbica (3793) | Cielniak 1926–1950 | 2: 59/1935 Kaczmarczyk × Zofja Cielniak; 28/1943 Stefan Pyzara × Krystyna Cielniak (Jan, Stanisława Klimer) | — |
| 31.12 ~11:23 | B | mazowieckie, wszystkie | Cielniak 1926–1950 | 0 (urodzenia Wierzbicy zindeksowane tylko do 1926) | — |
| 31.12 ~11:45 | S | mazowieckie, wszystkie | Kucharski Franciszek × Hernik 1880–1910 | 0 | — |
| 31.12 ~11:48 | S | mazowieckie, wszystkie | Kucharski Franciszek 1885–1905 | 84; Radom św. Jan 187/1891 Franciszek (Józef, Katarzyna Majewska) × Katarzyna Bujska | — |
| 31.12 ~11:55 | D | mazowieckie, wszystkie | Kucharska Katarzyna 1891–1912 | 178; Radom: dzieci Franciszka i Katarzyny Bulskiej – Adam 862/1905, Jan 762/1906 | — |
| 31.12 ~12:00 | B | mazowieckie, wszystkie | Kucharski × Bujska 1891–1912 | 0 | — |
| 31.12 ~12:03 | B | mazowieckie, wszystkie | Kucharski × Bulska 1891–1912 | 13; Radom: Franciszka 249/1894, Józef 1415/1903 (Franciszek, Katarzyna Bulska) | — |
| 31.12 ~13:20 | D | mazowieckie, wszystkie | Kucharska Katarzyna 1903–1905 | 22; Radom 7/1904 Katarzyna Kucharska, ojciec Franciszek (= z Bulskich, skan odczytany) | — |
| 31.12 ~13:40 | B | mazowieckie, wszystkie | Kucharska Marianna 1894–1898 | 260 (6 stron); Radom 703/1896 Maryanna, Franciszek × Katarzyna Balska, Nowy Świat | — |
| 31.12 ~14:10 | S | mazowieckie, wszystkie | Hernik Waleria 1885–1910 | 2; Radom 156/1893 Jan Terlicki × Walerya Hernik (Ludwik, Tekla Nosowska); Kaszów 2/1896 (inna) | — |
| 31.12 ~14:13 | S | mazowieckie, wszystkie | Terlicka Waleria 1894–1910 | 1, nie nasza (Hadynów 1901) – brak drugiego ślubu Walerii w indeksach | — |
- 2026-12-31 10:32–10:52 – Wsola (rid 5759 U 1794–1872, 4 strony; rid 5760 S 1815–1868; Bocheński U 1825–1860 near=1, S 1840–1868), przerwy ≥120 s. Wyciągi: wyniki/U-wsola-kucharski-1794-1872.md, wyniki/S-wsola-kucharski-1815-1868.md. Porcja 97.
| 31.12 ~12:33 | B | Radom św. Jan | Kucharski Jan 1897–1902 | 1 (Józef × Maryanna Szewczyk 33/1902 – nie nasz); urodzenia Jana (ur. ok. 1900, syn Franciszka i Katarzyny) brak | — |
| 31.12 ~12:38–12:47 | B/S/D | mazowieckie, wszystkie (najpierw z pustym rid – wyniki nieważne, powtórzone z rid=B/S/D) | Kucharski Sylwester | B: Kraszewo 17/1909, Malużyn 1/1913; S: Oleksów 30/1914 (Józef s. Sylwestra i Marianny Kalisz); D: nic naszego | — |
| 31.12 ~13:00 | B | mazowieckie, wszystkie (rid=B) | Hernik Waleria 1860–1885 | 0 | — |
| 31.12 ~13:02 | B | mazowieckie, wszystkie (rid=B) | Hernik × Nosowska 1855–1890 | 4: Radom św. Jan 337/1879 Jan, 418/1882 Stefan Ludwik, 470/1884 Anna, 249/1889 Stanisława (Ludwik × Tekla Nosowska) | — |
| 31.12 ~13:04 | D | mazowieckie, wszystkie (rid=D) | Terlicki 1893–1915 (str. 1) | **Radom św. Jan 759/1894 Walerya Terlecka (Ludwik, Tekla Nosowska)** – kandydatka na Walerię z Herników odpada | — |
