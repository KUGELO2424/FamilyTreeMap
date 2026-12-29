# HANDOFF: gdzie jesteśmy

Plik dla kolejnej rozmowy z Claude: co zrobione, co dalej, jakie są tropy. Plan całości w `PLAN.md`.

## Stan na 29.12.2026

**Fazy 0 i 1 zrobione, faza 2 w toku** (linia Cielniak/Klimer w Wierzbicy sięga już pokolenia ur. ok. 1830–1840).

- Repozytorium git (gałąź `main`); Faza 0 to `ad19def`, Faza 1 to `42d534d`; faza 2 w kolejnych commitach.
- Postgres 17 w Dockerze: kontener `drzewo-db`, port `127.0.0.1:5434`, hasło w `.env` (poza Gitem).
- Baza: 67 osób (8 żyjących), 31 małżeństw, 66 dokumentów, 194 dowody, 32 otwarte zagadki, 21 miejsc z położeniem, 27 parafii. Najstarszy znany rok urodzenia: 1704 (Antoni Tukalski-Nielubowicz, za artykułem Czeppe z ksiąg Pińska); z dokumentów: 1839 (Szymon Niewiadomski i Marianna Iwińska, parafia Ciechanów).

## Faza 1: co ustaliliśmy

- **Zasady serwisów:** `badania/zasady.md`. Najważniejsze: Geneteka (robots.txt `Crawl-delay: 120`), Metryki i FamilySearch zabraniają masowego pobierania, więc **tylko ręcznie, pojedyncze wyszukiwania**, bez kolejki z automatem. Nie publikujemy indeksów ani skanów. Nominatim skryptem (1/s, cache), archive.org przez API.
- **Parafie:** `badania/parafie.md` (z linkami) i `badania/parafie.json` → `db/03_parafie.sql` (generator `badania/parafie_sql.mjs`).
- **Położenie miejsc:** `badania/nominatim.mjs` → `db/90_polozenie.sql`; surowe odpowiedzi w `badania/nominatim/`.
- **Blokady:** szukajwarchiwach.gov.pl (Incapsula), metryki.genealodzy.pl (403), FBC (weryfikacja przeglądarki) i katalog FamilySearch (logowanie) nie przepuściły agentów. Te serwisy trzeba otwierać ręcznie w zwykłej przeglądarce.

### Najważniejsze ustalenia o parafiach

- **Wierzbica:** urodzenia zindeksowane w Genetece za 1907–1926, czyli z rokiem 1925; śluby za 1914–1944. Księgi z lat 1810–1945 w AP Radom (zespół 58/170/0), są skany. → Stanisława ur. 15.05.1925 powinna być w indeksie.
- **Garbatka:** własna parafia dopiero od 22.02.1932 (wydzielona z Gródka i, według diecezji, z Brzeźnicy). Wcześniej Garbatka należała do **parafii Gródek**. Urodzenie Jerzego ok. 1915–1928 szukać w Gródku i Brzeźnicy. Gródek ma zindeksowane urodzenia tylko za 1916–18 i 1920, Brzeźnica za 1812–1922.
- **Ewangelicy:** parafia ewangelicko-augsburska w Radomiu (od 1826, AP Radom 58/179/0, filia w Kozienicach?). Nazwisko Schlesinger występuje też wśród Żydów: księgi okręgów bóżniczych Radom i Kozienice też są w AP Radom.

## Faza 2: pierwsze wyszukiwania (kolejność)

1. Geneteka, Wierzbica, urodzenia 1925: nazwisko Cielniak. Cel: imię ojca Stanisławy, potwierdzenie matki z d. Klimer.
2. Geneteka, Wierzbica i sąsiednie parafie, śluby 1910–1925: para Cielniak + Klimer. Cel: rodzice obojga (pokolenie ur. ok. 1890).
3. Geneteka, region radomski: Szlezyngier i warianty (Schlesinger, Szlezynger, Szlesinger). Urodzenia 1900–1926 (Gródek, Brzeźnica, Kozienice, Radom ewang.), śluby Szlezyngier + Budzyńska ok. 1895–1925.
4. Herbarze w domenie publicznej (Polona) i dawna prasa (archive.org): ród Tukalskich-Nielubowiczów. To nie Geneteka, więc może iść równolegle.
5. Ręcznie (właściciel, zwykła przeglądarka): potwierdzić zespoły AP Radom na szukajwarchiwach.gov.pl. Lista w `badania/parafie.md`, sekcja „Od czego zacząć szukanie”.

## Faza 2: co znaleźliśmy (29.12.2026)

Zasada pracy: jedno wyszukiwanie w Genetece co najmniej co 2 minuty, przed każdym `node badania/czekaj.mjs geneteka` (metryki: `czekaj.mjs metryki`, 60 s). Dziennik i `rid` parafii: `badania/geneteka/README.md`; wyniki: `badania/geneteka/wyniki/`; odczyty skanów: `badania/skany/`.

- **Ojciec Stanisławy (ur. 1925) to Jan Cielniak**, syn Grzegorza i Maryanny z d. Wojtala. Ślub ze Stanisławą Klimer 23.02.1919 w Wierzbicy (akt 21), mieszkali w Szczepanówce. Jan zmarł 08.04.1938 (akt 16/1938). Dzieci: Zygmunt (1920), Krystyna (1922), Stanisława Zofia (1925, akt 105, ur. w Szczepanówce).
- **Rodzice Stanisławy z d. Klimer: Feliks Klimer i Katarzyna Bieniek**, ślub w Wierzbicy 26.09/08.10.1895, akt 44, skan odczytany i przetłumaczony. Feliks: wdowiec, 34 lata, syn zmarłego Romana i Karoliny z Siwierskich. Katarzyna: 24 lata (?), z Polan, córka zmarłego Dominika i Magdaleny z L… (nieczytelne).
- **Hipotezy:** Karolina Klimer z d. Siwirska, wdowa, w 1893 r. wyszła za Konstantego Jabłońskiego (Kowala-Stępocina); Maryanna Klimer (ślub 1902) to córka Feliksa z pierwszego małżeństwa z Ludwiką Jarząbek; Grzegorz Cielniak (zm. 1939, syn Urbana) to ojciec Jana, ożeniony ponownie z Eleonorą Mierzwą.
- **Luki w indeksie Wierzbicy:** urodzenia 1841–1906, śluby 1841–1877 i 1904–1913, zgony 1841–1914 nie są w Genetece (tabela w `badania/geneteka/README.md`). Dlatego nie ma urodzeń Jana, Feliksa i Katarzyny: trzeba przeglądać skany.
- **Bez wyników w zindeksowanych latach:** śluby Cielniak 1878–1894, ślub Wojtala (tylko Iłża), drugi ślub z Duralskim 1920–1944, zgon Katarzyny Klimer 1915–1948.
- **Feliks Klimer zmarł 20.12.1935 w Szczepanówce** (akt 80/1935; w indeksie rodzice Roman i Karolina, zgodnie ze skanem z 1895).
- **Z drzewo.txt (aktualizacja):** Maria Tukalska-Nielubowicz z d. Milewska, córka Stefana Milewskiego i Jadwigi z d. Firniss; oboje zmarli w Radomiu.

### Linia Szlezyngier (29.12.2026, 13:11–13:27)

- **Karol Roman Szlezyngier ożenił się z Józefą Budzyńską w 1925 r. w parafii Lekowo (Regimin, pow. ciechanowski), akt 22** (indeks Geneteki; skan w genbazie, nieoglądany). Ślub katolicki. Rodzice Karola: Franciszek i Cecylia z d. Kowalska. Rodzice Józefy: Józef i Feliksa z d. Niewiadomska. Pewność: prawdopodobne (tylko indeks).
- **Rodzeństwo Karola** (ci sami rodzice): Zygmunt Izydor (ur. 05.04.1893 w Rytwianach, par. Staszów), Antoni (ur. 16.01.1905 w Suchowoli, par. Osiek), oba wpisy z pisownią Szlezengier; Zygmunt (ślub 1916, Radom św. Jan, akt 125), Cecylia Janina (ślub 12.11.1918, Radom, akt 295), Genowefa Helena (ślub 1926, Radom Opieki NMP, akt 1). Rodzina przyszła do Radomia z okolic Staszowa i Osieka (dziś świętokrzyskie, księgi w AP Kielce, Oddział Sandomierz).
- **Jerzy** urodził się więc po 1925 r. Indeksy urodzeń Gródka, Brzeźnicy i Radomia kończą się na latach 1920–1922: Geneteka go nie pokaże.
- Brzeźnica, śluby Szlezyngier i Budzyńska: 0 wyników. Radom ewangelicki ma w Genetece tylko zgony 1910–22 i śluby 1920–21; po ślubie katolickim nie jest już priorytetem.
- **Skan aktu 22/1925 odczytany** (GenBaza, AP Mława; `badania/skany/1925-lekowo-M-22-szlezyngier-budzynska.md`): ślub **24.05.1925**. Karol: 25 lat, **ur. w Tursku Wielkim, parafia Niekrasów** (koło Osieka), mieszkał w Warszawie (par. św. Stanisława), zawód „k… technik (?)”. Józefa: 18 lat, ur. i mieszkała w **Regiminie** przy ojcu **stolarzu** Józefie; matka Feliksa już nie żyła. Pewność całej czwórki rodziców podniesiona do `pewne`.
- **Akt urodzenia Karola odnaleziony: 102/1899, Niekrasów** (GenBaza, AP Sandomierz; `badania/skany/1899-niekrasow-U-102-karol-roman-szlezyngier.md`): ur. **9.08.1899 w Tursku**, chrzest 16.09.1899. Ojciec Franciszek, 35 lat, **nauczyciel szkoły w Tursku** (ur. ok. 1864), matka Cecylia z Kowalskich, 33 lata (ur. ok. 1866). Geneteka tego aktu nie ma; znaleziony w skorowidzu księgi (poz. 136, „Шлезингеръ”).
- **Józefa i jej matka w Lekowie** (indeks Geneteki, 29.12): Józefa ur. **1906, akt 4** (przełom 1905/1906). Feliksa z Niewiadomskich zm. **1920 w Regiminie, akt 53, 56 lat** (ur. ok. 1864), córka **Szymona i Marianny**. Józef i Feliksa mieli co najmniej dziesięcioro dzieci ok. 1890–1912. Ślub Franciszka i Cecylii: Staszów i Osiek 1891–1892 bez wyniku, Niekrasów niesprawdzony (Chrome przestał odpowiadać).
- **Ślub Józefa Budzyńskiego i Feliksy Niewiadomskiej: 1882, parafia Ciechanów, Niechodzin, akt 65** (indeks Geneteki). Józef: syn Józefa i Ludwiki z Pawłowskich. Feliksa: córka Szymona i Marianny z Iwońskich. Linia Budzyńskich sięga więc pokolenia ur. ok. 1810–1840.
- **Feliksa Niewiadomska ur. 1865 w Niechodzinie, parafia Ciechanów, akt 4** (indeks Geneteki; przełom 1864/1865). Rodzice Szymon i Marianna z Iwońskich, zgodni z aktem ślubu i zgonu.
- **Józef Budzyński ur. 1859 w Klicach, parafia Lekowo, akt 2** (indeks Geneteki), **pogrobowiec**: ojciec Józef zm. ok. 1858. Prawdopodobni starsi bracia Julian (1850) i Jan (1852) z Chotumia, parafia Sulerzyż (ci sami rodzice, niepotwierdzone).
- **Niewiadomscy i Iwińscy (Geneteka, 29.12, 15:03–15:27)**: Szymon Niewiadomski **ur. 24.03.1839 Ujazdówek** (Ciechanów 48), syn Józefa i Józefy z Olszewskich; Marianna Iwińska **ur. 28.07.1839 Niechodzin** (Ciechanów 110), córka Jana i Franciszki (Dyfer albo Bazylak – rozbieżność indeksów). **Ślub 1860, Ciechanów 14.** Szymon zm. prawdopodobnie 1866 (akt 58, bez wieku); Marianna 2° 1871 Antoni Kaczorowski (akt 28). Bez wyniku: zgon i ślub Józefa Budzyńskiego st., Ludwika po 1858, ślub Józefa Niewiadomskiego i Józefy Olszewskiej, ślub Jana Iwińskiego, zgon Marianny, zgon Józefa Budzyńskiego (ur. 1859) po 1925. Linia Budzyńskich/Niewiadomskich wyczerpana w indeksie Geneteki; dalej tylko skany (Ciechanów, Lekowo, Sulerzyż).
- **Szlezyngierowie i Kowalscy (Geneteka, 29.12, 15:36–16:02)**: **Cecylia Waleria Kowalska ur. 06.11.1866 w Oblasie, parafia Zakrzew pod Radomiem** (akt 67), córka Jakuba i Marianny z Orlickich; **zm. 17.09.1931 Radom NMP** (akt 161, ci sami rodzice). **Karol Roman zm. 27.08.1945 Radom św. Jan** (akt 654). Franciszek **prawdopodobnie zm. 20.05.1933 Radom NMP** (akt 110), syn Józefa i Marianny Stadnickiej (indeks bez wieku i żony; skan rozstrzygnie). Rodzeństwo Karola dopisane: Janina Marta (ślub 1943 Warszawa-Mokotów), Antonina (zm. 1912 Radom), Antoni (zm. 1905 Suchowola). Bez wyniku: ślub Franciszka i Cecylii (mazowieckie, Warszawa, łódzkie; Kowalska Cecylia 1883–1893), urodzenie Franciszka (Szlezyngier/Szlezengier 1850–1872, Stadnicka). Hipoteza „Franciszek z Wąchocka” osłabiona (inna matka). Indeks Geneteki dla Szlezyngierów wyczerpany.
- **Tukalscy-Nielubowiczowie (drzewo.txt + Geneteka, 29.12, 16:15–16:29)**: rodzina dopisała linię Hieronim (ur. 10.12.1902 Mutwica, dziś obwód rówieński, ok. 30 km na płd. od Pińska) ← Stanisław (pochowany w Pińsku) i Anna z Skorsaków (deportowana 1940 do Kazachstanu) ← Władysław (pochowany w Jenkowiczach) i Malwina z Jurkowskich ← Benedykt i Paulina „Obrien(?)” ← Mateusz (1733–1796). Wszystko z pewnością „rodzina”. Geneteka (Białoruś, Ukraina) bez trafień: Tukalscy i Nielubowiczowie w indeksie to rodziny z Zelwy, Słonimia i Różany, nic z Pińska. Jenkowicz nie udało się zlokalizować.
- **Tukalscy-Nielubowiczowie: Indeks Represjonowanych i herbarze (29.12, 16:34–17:05)**: Indeks Represjonowanych (IPN) ma Annę Tukalską-Nielubowicz, ur. 1875, deportowaną w lutym 1940 r. z Pińska do Kazachskiej SRR, zm. 26.09.1940 (ankieta IR/9394, IPN BU 2894), więc Anna jest teraz „prawdopodobna”. Uruski, t. 12, s. 91: Nielubowicz h. Kościesza, przydomek Tukalski, ziemia pińska; „Mateusz, prawnik i historyk, sekretarz sejmu 1784 r.”, pomagał Naruszewiczowi. Konstytucje sejmu grodzieńskiego 1784 podpisał Mateusz Tukalski Nielubowicz. Boniecki kończy się na „Ma”, a hasło Jurkowski u Uruskiego nie wiąże się z Malwiną. Słownik geograficzny na dir.icm.edu.pl pokazał kontrolę „czy nie jesteś botem” (403), więc skorzystałem z tych samych tomów na Polonie: t. VI, s. 820 – Mutwica, wieś i dobra w pow. pińskim, gm. Moroczna, „dziedzictwo dawne Nielubowiczów”. W Morocznej była cerkiew parafialna; parafii katolickiej Słownik nie podaje. Jenkowicz w Słowniku brak; hipoteza: Niańkowicze obok Mutwicy.
- **Tukalscy-Nielubowiczowie: artykuł Czeppe i prasa z Polony (29.12, 17:17–17:40)**: M. Czeppe, „Żywot Mateusza Tukalskiego Nielubowicza dla PSB” (IH PAN, RCIN 263024; notatki `badania/czeppe/README.md`) podaje daty z ksiąg Pińska (NGAB): Mateusz chrz. X.1745, ∞ 31.05.1772 Bogumiła z Rodziewiczów, zm. 5.06.1797 w Nienkowiczach; jego rodzice Antoni (1704–1784, pułkownik) i Joanna z Rychterskich (∞ 24.05.1744 Pińsk); Benedykt ochrzczony 1793, zm. 12.02.1856; Władysław 1834–1907, powstaniec styczniowy. **„Jenkowicze” z drzewo.txt to Nienkowicze** (Неньковичі), ok. 7 km od Mutwicy. Linia Mateusz → Hieronim teraz „prawdopodobna”. Polona (pełny tekst): Nad Świsłoczą 1914 – Kazimierz T.-N. właścicielem Nienkowicz, Anna – Wieszni; Kurjer Warszawski 1909 – nekrolog Jana T.-N. (ok. 1827–1909, obywatel gub. mińskiej; może syn Benedykta); Warszawianka 1927 – Mutwica „Heronima Jana i Anny” i Wiesznia Władysława na licytacji Wileńskiego Banku Ziemskiego; Stanisław T.-N. w zarządzie Towarzystwa Polaków Politechników w Dreźnie 1884–1886 (trop, niepotwierdzony); pożar wsi Nienkowicze w maju 1937. baza.rodro.pl ma w robots.txt zakaz dla wszystkich robotów – nie używam, zostaje do ręcznego przejrzenia przez właściciela.
- **Tukalscy-Nielubowiczowie: hipoteka Mutwicy i Niesiecki (29.12, 17:41–17:50)**: Obwieszczenia Publiczne 20/1926 – Sąd Okręgowy w Pińsku reguluje hipotekę Mutwicy (1247 dziesięcin) na żądanie **Heronima-Jana**, po zmarłych **Władysławie (1907)** i **Stanisławie-Benedykcie (1911)**. To pierwszy urzędowy dokument łączący trzy pokolenia; Stanisław i Hieronim są teraz „prawdopodobni”, zagadka o rodzicach Hieronima rozwiązana. Niesiecki-Bobrowicz t. 9 s. 149: ojciec Antoniego to Stanisław (cześnik piński u Uruskiego), dalej Melchior ∞ Rodziewiczówna ← Lenart ← Bartłomiej (pow. wołkowyski) – dopisani jako „niepewni”. Parafia rzymskokatolicka w Mutwicy powstała dopiero w latach 20. XX w. (Elenchus 1928), więc chrztu Hieronima z 1902 r. szukać w Pińsku. Kazimierz T.-N. właścicielem Nienkowicz jeszcze w 1935 r.
- **Zgon Stanisława Benedykta (29.12, 17:55–18:20, Polona)**: „Słowo” 67/1911 – zmarł nagle **7.03.1911 w pociągu na stacji Łuków, lat 46**, „właściciel majątku Mutwica, w gub. mińskiej” (ur. ok. 1864). Stanisław T.-N. w 1884–1886 w Towarzystwie Naukowym Polaków Politechników w Dreźnie (trop, „niepewne”). Hieronim w 1925 r. w Cieszynie (korporacja „Kujawia”, Związek Młodzieży Monarchistycznej), w 1942 r. w komitecie opiekuńczym RGO w Jędrzejowie – trop do drogi rodziny do Koszalina. Informator 1889/90: Nienkowicze „Tukalski-Nielubowicz I. B.” – zapewne Jan Benedyktowicz. Nowa zagadka: akt zgonu w parafii Łuków 1911 (Geneteka).
- **Łuków 1911 (29.12, 18:22–18:39, Geneteka + metryki)**: aktu zgonu Stanisława w parafii Łuków **nie ma** (Geneteka nie indeksuje Łukowa po 1868; skany AP Siedlce, zesp. 601: skorowidz Т/М/Н i akty 117–140 z 1–15.03.1911). Zgon zapewne wpisano w parafii pochówku (Pińsk?). Notatka: `badania/skany/1911-lukow-Z-brak-tukalski.md`.
- **Prasa z marca 1911 (29.12, 18:40–19:26, Polona)**: Kurjer Warszawski 67/1911 (dod. poranny) – Stanisław zmarł „w pociągu pocztowym na odnodze brzeskiej od st. Łuków … w wagonie 2-ej kl.”, „obywatel ziemski z pow. pińskiego”. Słowo 72/1911, „Lista zmarłych”: „**W Pińsku** Tukalski-Nielubowicz Stanisław, obywatel ziemski, l. 45” – wspiera pogrzeb w Pińsku. Płatnego nekrologu w KW 68–79 i Słowie 68–73 nie ma. Nowe tropy (wycinki): Kazimierz T.-N. z Nienkowicz i Edyta Ratyńska (Kraj 24/1905), Antoni T.-N. sprzedał ok. 2240 dzies. w pow. pińskim (1925).
- **Kazimierz 1905 i Antoni 1925 (29.12, 19:29–19:45, Polona)**: „Kraj” 24/1905 – **Kazimierz T.-N., właściciel Nienkowicz, ślub 14.06.1905 w kaplicy Maltańskiej w Petersburgu z Edytą Ratyńską** (córką Bohdana, dobra Sińcze, pow. ihumeński). Gazeta Sądowa 7/1925 (i Obwieszczenia 12/1925) – Antoni T.-N. sprzedał Aleksandrze Korol majątek **Planta-Murowana** (gm. Pohost Zahorodzki, ok. 2240 dzies.). Obu nie dodałem jako osób – brak drugiego szczegółu łączącego z linią Stanisława; zapisane w zagadce 48.
- **Ojciec Kazimierza (29.12, 19:38–19:54, Polona)**: „Słowo” 151/1905 – Kazimierz był **synem „pp. Janostwa Tukalskich-Nielubowiczów”** (Jan żył w 1905; zgadza się z Janem zm. 1909 i „I. B.” na Nienkowiczach 1889/90). Nienkowicze: parcelacja 200 ha 1927, w 1939 „p. N. Nielubowiczowa”. Obwieszczenia 82/1925 (tylko wycinki): Anna T.-N. żąda regulacji majątku 1156 dzies. po Władysławie i Stanisławie-Benedykcie. Jana i Kazimierza nadal nie ma jako osób – brakuje ogniwa Jan → Benedykt.
- **Zgon Jana w Warszawie (29.12, 19:57–20:05, Geneteka + metryki)**: akt 575/1909 św. Aleksander – **Jan Antoni T.-N., ur. w Nienkowiczach ok. 1827, syn Benedykta i Pauliny z O'Brynów** (brat Władysława), zm. 17/30 IX 1909 przy Hożej; wdowa **Leokadia z Mogilnickich** (akt 187/1911: córka Jana i Julii z Wereszczaków, ur. ok. 1840 w gub. grodzieńskiej). Dodani do drzewa: Jan, Leokadia, syn Kazimierz z Nienkowicz (matka Leokadia – niepewne) i jego żona Edyta Ratyńska. Zagadka 47 rozwiązana.
- GenBaza: wbudowana przeglądarka dostaje 403 (Cloudflare); stopka stron prosi agentów o przerwanie. Właściciel zgodził się na pojedyncze strony w swoim Chrome (zasady w `badania/zasady.md`).
- Inny Karol Szlezyngier (żona Jadwiga Tołoczko) miał córkę Leokadię (ślub w Radomiu 1923); związek nieznany.

### Następne wyszukiwania

1. Skan aktu zgonu Jana Cielniaka 16/1938 (FamilySearch, wymaga logowania właściciela): wiek, miejsce urodzenia.
2. Skany Wierzbicy na metryki (co 60 s, zaczynając od skorowidza na końcu rocznika): urodzenie Feliksa ok. 1860–1862, Katarzyny ok. 1870–1872 w Polanach (nazwisko Magdaleny), Jana Cielniaka ok. 1888–1898. Te lata nie są w Genetece.
3. Geneteka: śluby Jarząbek 1878–1903 (pierwsze małżeństwo Feliksa).
4. Szlezyngier: urodzenie Karola gotowe (102/1899 Niekrasów), Cecylia ur. 1866 Oblas (Zakrzew), zgony Cecylii 1931, Franciszka (prawd.) 1933 i Karola 1945 w Radomiu; indeks Geneteki wyczerpany (29.12). Dalej skany: zgon Franciszka 110/1933 Radom NMP (wiek, miejsce urodzenia), księgi ślubów Zakrzewa ok. 1886–1892 (ślub Franciszka i Cecylii), pochodzenie Franciszka (nauczyciel), skorowidze ślubów w GenBazie (AP_Sandomierz) za zgodą właściciela; Niekrasów 1888–1892 i Staszów/Osiek 1888–1890 jeszcze niesprawdzone; Budzyńscy: skan ślubu 65/1882 Ciechanów (wiek, miejsca urodzenia), indeksy Geneteki wyczerpane (29.12); skany: Ciechanów 1839 (48, 110), 1860 (14), 1866 (58), 1871 (28), 1882 (65), Lekowo 1858–1859 (zgon Józefa st.), skan urodzenia Józefy 4/1906; akt urodzenia Zygmunta 107/1893 Staszów na metryki (wiek rodziców); ślub Franciszka i Cecylii ok. 1885–1893, zgony Szlezyngierów w mazowieckim.
5. Milewski / Firniss w Radomiu (zgony, śluby; parafia ewangelicka).
6. Tukalscy-Nielubowiczowie: artykuł Czeppe i pełny tekst Polony („Nienkowicze”, „Tukalski-Nielubowicz”) przejrzane 29.12 (strona 2 wyników „Nienkowicze” i trafienia „Nielubowicz”/„Mutwica” jeszcze nie). Do zrobienia przez właściciela: baza rodro.pl „Polesie” (robots.txt blokuje automaty), maszynopis Hieronima w Bibliotece Kórnickiej (rkp. 13556), księgi Pińska RK (NGAB f. 592, f. 937) na FamilySearch. Akt zgonu Jana T.-N. 1909 w Warszawie (Geneteka). Wcześniej: Geneteka wyczerpana; Indeks Represjonowanych i herbarze (Uruski, Boniecki) sprawdzone 29.12. Słownik geograficzny sprawdzony na Polonie (Mutwica = dobra Nielubowiczów). Dalej: parafia katolicka dla Mutwicy (Pińsk? Pohost Zahorodzki?) albo cerkiew w Morocznej; Niańkowicze jako Jenkowicze; ankieta IR/9394 w Archiwum IPN (wniosek właściciela); biogram Mateusza (PSB, Estreicher); księgi Pińska na FamilySearch (logowanie właściciela); akta Heroldii w NIAB/LVIA.

## Jak pracować z bazą

```powershell
npm run db:up      # uruchamia kontener
npm run db:build   # kopia do kopie/, potem odbudowa z plików + kontrole
npm run db:psql    # konsola SQL
```

- Źródłem prawdy są pliki `db/schema.sql`, `db/NN_*.sql` i `db/kontrole.sql`. Nowe odkrycia trafiają do kolejnego pliku (`05_...sql` itd.); `01_rodzina.sql` poprawiamy tylko wtedy, gdy rodzina zmieni `drzewo.txt`. Położenie miejsc jest w `90_polozenie.sql` (generowany, wykonuje się po wszystkich porcjach).
- Budowa idzie w jednej transakcji: jeśli kontrole nie przejdą (np. rodzic młodszy od dziecka), baza zostaje bez zmian, a skrypt wypisuje, co jest nie tak.
- Pythona na tym komputerze nie ma: skrypty piszemy w Node (`.mjs` lub TypeScript przez `tsx`).

## Ustalenia z właścicielem

- Spośród dziadków i pradziadków żyją: **Halina, Lidia, Seweryn**. Ryszard i starsi nie żyją.
- Osób żyjących nie wyszukujemy w zewnętrznych serwisach.
- Domowe dokumenty i groby: pytanie odłożone na później.
- Odpisy z USC: na razie nie.
- Logowanie i CAPTCHA w serwisach robi właściciel sam.

## Tropy według siły

1. **Cielniak / Klimer**: rozpracowane do pokolenia Romana Klimera i Dominika Bieńka (zob. faza 2). Dalej: urodzenie Jana Cielniaka, nazwisko Magdaleny, ślub Romana i Karoliny.
2. **Szlezyngier / Budzyńska**: Jerzy (Garbatka?), syn Karola i Józefy z d. Budzyńskiej. Rzadkie nazwisko, warianty Schlesinger/Szlezynger. Sprawdzić też parafie ewangelickie.
3. **Tukalski-Nielubowicz**: Hieronim + Maria z d. Milewska (córka Stefana Milewskiego i Jadwigi z d. Firniss, zmarłych w Radomiu) → Seweryn ur. 1946 w Koszalinie. Prawdopodobnie przesiedleńcy z Kresów; ród szlachecki, więc warto sprawdzić herbarze.
4. **Kucharski**: Józef + Marianna (nazwisko rodowe nieznane). Bez USC lub rozmowy z Haliną słaby trop.
5. **Sikora**: Stanisław + Stanisława. Halina żyje i jest najlepszym źródłem.

