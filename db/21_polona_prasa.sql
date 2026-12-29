-- Porcja 21: wyszukiwanie pełnotekstowe Polony (29.12.2026 17:20–17:40): „Nienkowicze” (38 trafień), „Tukalski-Nielubowicz” (67 trafień).
-- Strony otwierane pojedynczo, co najmniej 60 s odstępu (badania/czekaj.mjs polona). Szczegóły: badania/polona/README.md.

-- Dokumenty odczytane ze stron (warstwa OCR, egzemplarze BN).
insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('polona:f2a6669f-c208-41f0-a262-d48acb2e63e3:s105', 'kalendarz informacyjny',
   'Nad Świsłoczą: kalendarz miński informacyjny na rok 1914, s. 72 i 105: właściciele ziemscy pow. pińskiego', 1914, null, null, 'Nienkowicze', 'polski',
   '{"s72":"K. Tukalski-Nielubowicz, poczta Pińsk, majątek Nieńkowicze","s105":[{"wlasciciel":"Tukalska-Nielubowicz Anna","majatek":"Wiesznia","gmina":"Witczewicze","dziesieciny":2185},{"wlasciciel":"Tukalski-Nielubowicz Kazimierz","majatek":"Nieńkowicze (OCR: Nieukowicze)","gmina":"Moroczno","dziesieciny":2120}]}',
   'https://polona.pl/item-view/f2a6669f-c208-41f0-a262-d48acb2e63e3?page=122', '2026-12-29 17:33+01', 'browser',
   'Spis właścicieli ziemskich powiatu pińskiego (skan 123) i spis adresowy (skan 90). Mutwicy w spisie nie znalazłem w OCR – może być pod innym właścicielem lub zniekształcona.'),
  ('polona:ea603603-4a56-4368-b827-71ca39566023:s9', 'nekrolog prasowy',
   'Kurjer Warszawski R. 89, nr 270 (30 IX 1909), s. 9: nekrolog Jana Tukalskiego-Nielubowicza', 1909, null, null, 'Warszawa', 'polski',
   '{"zmarly":"Jan Tukalski-Nielubowicz","opis":"obywatel ziemski gub. mińskiej","zgon":"17 (30) września 1909, Warszawa","wiek":82,"pochowanie":"w grobach rodzinnych"}',
   'https://polona.pl/item-view/ea603603-4a56-4368-b827-71ca39566023?page=8', '2026-12-29 17:35+01', 'browser',
   'Ten sam zgon w Dzienniku Powszechnym nr 270 (2 X 1909), s. 2 (lista zmarłych). Ur. ok. 1827. Miejsca pochówku nekrolog nie podaje.'),
  ('polona:0b3b1763-b3e3-40a0-ba89-939b0140a645:s12', 'obwieszczenie prasowe',
   'Warszawianka R. 4, nr 113 (26 IV 1927), s. 12: licytacje Wileńskiego Banku Ziemskiego, okręg sądowy piński', 1927, null, null, 'Mutwica', 'polski',
   '{"ogloszenie":"Licytacje na nieruchomości ziemskie w rejonie Pińskiego Okręgu Sądowego, Wilno, gmach Wileńskiego Banku Ziemskiego; 10 VI i 30 VI 1927","pozycje":[{"wlasciciel":"Tukalski-Nielubowicz Heronim Jan i Anna Tukalska-Nielubowiczowa","majatek":"Mutwica","powiat":"piński"},{"wlasciciel":"Tukalski-Nielubowicz Władysław","majatek":"Wiesznia","powiat":"piński"}]}',
   'https://polona.pl/item-view/0b3b1763-b3e3-40a0-ba89-939b0140a645?page=11', '2026-12-29 17:38+01', 'browser',
   'Lista dłużników banku (zaległe raty) wystawionych na licytację. Kolumna hektarów w OCR rozjechana, więc obszaru nie przypisuję. '
   || 'To samo ogłoszenie w Monitorze Polskim nr 84 (12 IV 1927), s. 11; w Monitorze Polskim nr 85 (14 IV 1931), s. 27 znów „Tukalski-Nielubowicz Heronim i Anna” (tylko wycinek z wyników wyszukiwania).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('polona:0b3b1763-b3e3-40a0-ba89-939b0140a645:s12', 'hieronim-tukalski-nielubowicz', 'współwłaściciel Mutwicy (1927)', 'prawdopodobne',
   '„Heronim Jan” Tukalski-Nielubowicz razem z Anną: zgadza się imię, majątek Mutwica (miejsce urodzenia z drzewo.txt) i imię matki. Może znaczyć, że miał drugie imię Jan i że ojciec Stanisław nie żył już w 1927 r.'),
  ('polona:0b3b1763-b3e3-40a0-ba89-939b0140a645:s12', 'anna-skorsak', 'współwłaścicielka Mutwicy (1927)', 'prawdopodobne',
   'Anna Tukalska-Nielubowiczowa współwłaścicielką Mutwicy razem z Hieronimem – pasuje do matki Hieronima (drzewo.txt, Indeks Represjonowanych: deportowana z Pińska 1940).')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update osoba set uwagi = uwagi
  || ' Prasa (Polona): 1927 i 1931 współwłaściciel Mutwicy z Anną (licytacje Wileńskiego Banku Ziemskiego, Warszawianka 113/1927, Monitor Polski 84/1927 i 85/1931) – tam „Heronim Jan”. '
  || '1919: „Tukalski-Nielubowicz” referentem w Zarządzie Cywilnym Ziem Wschodnich (Dziennik Urzędowy ZCZW nr 20, 1 X 1919, s. 4 – imienia nie widać we wycinku). '
  || '1942: Hieronim Tukalski-Nielubowicz lustrował 12 delegatur w powiecie (Nowy Czas nr 139, 26/27 XI 1942, s. 2 – wycinek). '
  || '1971–1974: artykuły wspomnieniowe w prasie (Bibliografia Zawartości Czasopism, m.in. „Przemiany” 1974 nr 3).'
where id = 'hieronim-tukalski-nielubowicz';

update osoba set uwagi = uwagi
  || ' Prasa (Polona): w 1927 i 1931 r. Anna Tukalska-Nielubowiczowa współwłaścicielką Mutwicy razem z Hieronimem (licytacje Wileńskiego Banku Ziemskiego).'
where id = 'anna-skorsak';

update miejsce set uwagi = uwagi
  || ' Prasa i kalendarze (Polona, 29.12.2026): Informator handlowo-przemysłowy 1889/90 s. 372: „Tukalski-Nielubowicz I. B., maj. Nienkowicze pow. Piński gub. Mińska” (wycinek z wyszukiwania; I. B. to być może Jan syn Benedykta). '
  || 'Nad Świsłoczą 1914, s. 105: Kazimierz Tukalski-Nielubowicz, Nieńkowicze, gm. Moroczno, 2120 dziesięcin. '
  || 'Słownik geograficzny t. VII s. 105: wś i folw., pow. piński, gm. Moroczna, 193 mk., cerkiew parafialna. '
  || '1925–1930: wpisy hipoteczne „Nieńkowicze lit.” (Gazeta Sądowa Warszawska), 1927 parcelacja 200 ha z majątku (Dziennik Urzędowy Ministerstwa Reform Rolnych, 1 II 1927, s. 33). '
  || 'Maj 1937: pożar wsi – ok. 200 budynków (Wyzwolenie 6–13 VI 1937, s. 11; Biuletyn Ogólny nr 143, 24 V 1937; Gazeta Poleska 6 VI 1937, s. 4) – wycinki z wyszukiwania.'
where id = 'nienkowicze';

update miejsce set uwagi = uwagi
  || ' 1927: majątek Hieronima Jana i Anny Tukalskich-Nielubowiczów na licytacji Wileńskiego Banku Ziemskiego (Warszawianka 113/1927). '
  || 'Ok. 1938: hodowla bydła czerwonego polskiego „Tukalski-Nielubowicz, Mutwica” (Księga zarodowa t. 3, s. 132 – wycinek).'
where id = 'mutwica';

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (Polona): Stanisław Tukalski-Nielubowicz w 1884–1886 sekretarz, potem przewodniczący Towarzystwa Naukowego Polaków Politechników w Dreźnie '
  || '(Kuryer Poznański 168/1884, 57/1885, 172/1885; Dziennik Poznański 58/1885, 168/1885, 83/1886); „kol. Nielubowicz” czytał o wpływie światła i ciepła na rośliny. '
  || 'Student z ok. 1860–1865 pasuje wiekiem do syna Władysława (ur. 1834), ale bez drugiej zgodnej cechy to tylko trop: szukać spisu studentów Politechniki Drezdeńskiej. '
  || 'W 1927 r. Mutwica należała już do Hieronima i Anny, więc Stanisław zmarł zapewne przed 1927 r.'
where osoba = 'stanislaw-tukalski-nielubowicz' and tresc like 'Daty Stanisława%';

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet) values
  ('wladyslaw-tukalski-nielubowicz', 'Jan Tukalski-Nielubowicz (ok. 1827 – 30.09.1909 Warszawa), „obywatel ziemski gub. mińskiej”: czy to starszy brat Władysława, syn Benedykta (Informator 1889/90: „I. B.”, maj. Nienkowicze)?',
   'Nekrolog: Kurjer Warszawski 270/1909, s. 9. Szukać aktu zgonu w Warszawie 1909 (Geneteka/metryki.genealodzy.pl, parafie warszawskie) – akt poda rodziców i może żonę.', 2),
  ('wladyslaw-tukalski-nielubowicz', 'Kazimierz (Nienkowicze 1914) i Władysław (Wiesznia 1927) Tukalscy-Nielubowiczowie oraz Anna z Wieszni (1914): jak są spokrewnieni z linią Stanisława?',
   'Nad Świsłoczą 1914 s. 105; Warszawianka 113/1927. Wiesznia = Weszna (tam zm. 1836 Gertruda, siostra Mateusza). Księgi hipoteczne Pińska, maszynopis Hieronima (BK rkp. 13556).', 3);
