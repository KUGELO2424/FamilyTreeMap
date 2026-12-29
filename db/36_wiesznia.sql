-- Porcja 36 (29.12.2026, ok. 21:50–21:59): Wiesznia (pow. piński, gm. Witczewicze) – kim byli „Władysław” (1927) i „Anna” (1914)?
-- ROZSTRZYGNIĘTE: Wiesznia to majątek linii Stanisława. Obwieszczenia Publiczne 82/1925 s. 4, poz. 25 (wycinki wyszukiwarki w obiekcie,
--   ta sama strona, tekst ciągły): „Na żądanie Anny Tukalskiej-Nielubowiczowej majątek ziemski Wiesznia … [pow.] pińskim, powierzchni
--   1156 dzies. 537 sążni kw., pozostały w spadku po Władysławie i Stanisławie-Benedykcie [Tukalskich-Nielubowiczach]”.
--   Zatem „Anna z Wieszni” (Nad Świsłoczą 1914) = Anna z Korsaków (Skorsak), wdowa po Stanisławie-Benedykcie (zm. 1911),
--   a „Władysław – Wiesznia” na liście licytacji 1927 = Władysław (1834–1907), na którego hipoteka była jeszcze zapisana.
--   Potwierdza to Monitor Polski 233/1937 s. 13: „Tukalscy-Nielubowiczowie Anna i Hieronim-Jan – Wiesznia” (matka i syn).
-- Monitor Polski 232/1932 s. 25 (skan odczytany): wykaz majątków – „Tukalscy-Nielubowiczowie Anna i Heronim-Jan, Mutwica, pow. piński, 1209,00 [ha]”.
-- FamilySearch: Нелюбович + miejsce „Вешня” – brak wpisów z Wieszni; trafienie 6VS2-5L3L (Władysława-Irena-Anela, ur. 2 X 1878,
--   ochrzczona 28 II 1879 w Krzemieńczuku, gub. połtawska; rodzice: „doktor Władysław i Sabina z Jagołkowskich Nielubowiczowie”,
--   film 007766509, poz. 14, obraz 4) – ODRZUCONE: inny Władysław (lekarz w Krzemieńczuku), nasz Władysław żonaty z Malwiną Jurkowską (1864), ziemianin na Pińszczyźnie.
-- Przy okazji: indeks kolekcji 4158550 ma zgony z pow. pińskiego 1800–1860 (prawosławne, np. Нестерович), ale nie katolickie Nielubowiczów.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('polona:cb6dd13c-956a-4cc7-8927-08abce4fc4f5:s13', 'wzmianka prasowa',
   'Monitor Polski R. 20, nr 233 (9 X 1937), s. 13: wykaz majątków ziemskich – Tukalscy-Nielubowiczowie Anna i Hieronim-Jan, Wiesznia', 1937, null, null, 'Wiesznia', 'polski',
   '{"wycinek":"Onisifora Sielce-Sieliszcze Drohicki 42014 902 Tukalscy-Nielubowiczowie Anna i Hieronim- Jan Wiesznia","wlasciciele":["Anna Tukalska-Nielubowicz","Hieronim-Jan Tukalski-Nielubowicz"],"majatek":"Wiesznia"}',
   'https://polona.pl/item-view/cb6dd13c-956a-4cc7-8927-08abce4fc4f5?page=12', '2026-12-29 21:53+01', 'browser',
   'Wycinek wyszukiwarki w obiekcie (warstwa OCR strony nie wczytała się). Rodzaj wykazu nieodczytany – zapewne wykaz z ustawy o reformie rolnej.'),
  ('polona:2ccdbb9f-8d28-4612-b330-3601028d968c:s25', 'wzmianka prasowa',
   'Monitor Polski R. 15, nr 232 (8 X 1932), s. 25: wykaz majątków ziemskich – Tukalscy-Nielubowiczowie Anna i Heronim-Jan, Mutwica, 1209 ha', 1932, null, null, 'Mutwica', 'polski',
   '{"wiersz":"Tukalscy-Nielubowiczowie Anna i Heronim-Jan | Mutwica | Piński | 1209,00","majatek":"Mutwica","powiat":"piński","powierzchnia_ha":"1209,00"}',
   'https://polona.pl/item-view/2ccdbb9f-8d28-4612-b330-3601028d968c?page=24', '2026-12-29 21:59+01', 'browser',
   'Odczyt ze skanu (tabela, powiększenie). Kolumny dalsze (kwoty) nieodczytane.'),
  ('familysearch:007766509:4:1879-1', 'akt chrztu',
   'Krzemieńczuk (gub. połtawska), chrzest 1/1879: Władysława-Irena-Anela Nielubowicz, ur. 2 X 1878 – ODRZUCONY (inna rodzina)', 1879, '1', null, 'Krzemieńczuk', 'rosyjski',
   '{"dziecko":"Władysława-Irena-Anela","urodzenie":"2 X 1878, Krzemieńczuk","chrzest":"28 II 1879, Krzemieńczuk","rodzice":"doktor Władysław i Sabina z Jagołkowskich Nielubowiczowie, prawowici małżonkowie","indeks":"FamilySearch 6VS2-5L3L"}',
   'https://www.familysearch.org/ark:/61903/3:1:3Q9M-CSM4-WQKY-Y?cc=4158550', '2026-12-29 21:59+01', 'browser',
   'Film 007766509, pozycja 14 („Полтава 1879”), obraz 4. Ojciec – lekarz w Krzemieńczuku; nie Władysław (1834–1907) z Pińszczyzny. Nie wiązać z drzewem.');

update dokument set uwagi = coalesce(uwagi || ' ', '')
  || '29.12.2026 (porcja 36): wyszukiwarka w obiekcie – poz. 25 na s. 4: „Na żądanie Anny Tukalskiej-Nielubowiczowej majątek ziemski Wiesznia … pińskim, powierzchni 1156 dzies. 537 sążni kw., pozostały w spadku po Władysławie i Stanisławie-Benedykcie”. Skan nadal się nie wczytuje.'
where klucz = 'polona:01753003-9db0-4ceb-95ac-599bb7d4beac:s5';

update dowod set pewnosc = 'pewne',
  uzasadnienie = 'Anna T.-N. żąda regulacji hipoteki majątku Wiesznia po Władysławie i Stanisławie-Benedykcie (teść i mąż) – trzy zgodne szczegóły.'
where osoba = 'anna-skorsak' and dokument = (select id from dokument where klucz = 'polona:01753003-9db0-4ceb-95ac-599bb7d4beac:s5');
update dowod set pewnosc = 'pewne'
where osoba = 'stanislaw-tukalski-nielubowicz' and dokument = (select id from dokument where klucz = 'polona:01753003-9db0-4ceb-95ac-599bb7d4beac:s5');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('polona:01753003-9db0-4ceb-95ac-599bb7d4beac:s5', 'wladyslaw-tukalski-nielubowicz', 'spadkodawca', 'pewne',
   'Wiesznia „pozostały w spadku po Władysławie i Stanisławie-Benedykcie” – ojciec i syn, wdowa Anna wnioskodawczynią.'),
  ('polona:f2a6669f-c208-41f0-a262-d48acb2e63e3:s105', 'anna-skorsak', 'właścicielka', 'prawdopodobne',
   'Anna T.-N., właścicielka Wieszni w 1914 r. – ten sam majątek, o który wdowa po Stanisławie wnosi w 1925 r. i który w 1937 r. należy do Anny i Hieronima-Jana.'),
  ('polona:0b3b1763-b3e3-40a0-ba89-939b0140a645:s12', 'wladyslaw-tukalski-nielubowicz', 'właściciel hipoteczny (zmarły)', 'prawdopodobne',
   '„Tukalski-Nielubowicz Władysław – Wiesznia” (licytacja 1927): hipoteka Wieszni wciąż na zmarłym w 1907 r. Władysławie (por. Obwieszczenia 82/1925).'),
  ('polona:cb6dd13c-956a-4cc7-8927-08abce4fc4f5:s13', 'anna-skorsak', 'właścicielka', 'pewne',
   'Anna i Hieronim-Jan T.-N. razem – matka i syn; majątek Wiesznia po Stanisławie-Benedykcie.'),
  ('polona:cb6dd13c-956a-4cc7-8927-08abce4fc4f5:s13', 'hieronim-tukalski-nielubowicz', 'właściciel', 'pewne',
   'Hieronim-Jan z Anną – Wiesznia; nazwisko podwójne i rzadkie imię podwójne.'),
  ('polona:2ccdbb9f-8d28-4612-b330-3601028d968c:s25', 'anna-skorsak', 'właścicielka', 'pewne',
   'Anna i Heronim-Jan T.-N. – Mutwica, pow. piński (majątek rodzinny, zob. Obwieszczenia 20/1926).'),
  ('polona:2ccdbb9f-8d28-4612-b330-3601028d968c:s25', 'hieronim-tukalski-nielubowicz', 'właściciel', 'pewne',
   'Heronim-Jan z Anną – Mutwica, 1209 ha.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update osoba set uwagi = uwagi
  || ' 29.12.2026 (porcja 36): właścicielka majątku Wiesznia (gm. Witczewicze, pow. piński) – 1914 (Nad Świsłoczą, 2185 dzies.), 1925 żąda regulacji hipoteki Wieszni (1156 dzies. 537 sążni) po Władysławie i Stanisławie-Benedykcie (Obwieszczenia 82/1925), 1937 z synem Hieronimem-Janem (Monitor Polski 233/1937); w 1932 z synem właścicielka Mutwicy, 1209 ha (Monitor Polski 232/1932).'
where id = 'anna-skorsak';

update osoba set uwagi = uwagi
  || ' 29.12.2026 (porcja 36): współwłaściciel Wieszni z matką (1937) i Mutwicy, 1209 ha (1932).'
where id = 'hieronim-tukalski-nielubowicz';

update osoba set uwagi = uwagi
  || ' 29.12.2026 (porcja 36): właściciel majątku Wiesznia w pow. pińskim – po jego śmierci (1907) i Stanisława (1911) przeszła na Annę; „Tukalski-Nielubowicz Władysław – Wiesznia” na licytacji 1927 to zapis hipoteczny na zmarłym. Nie mylić z doktorem Władysławem Nielubowiczem z Krzemieńczuka (żona Sabina Jagołkowska, córka ur. 1878).'
where id = 'wladyslaw-tukalski-nielubowicz';

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (porcja 36): ROZSTRZYGNIĘTE dla Wieszni – Wiesznia to majątek Władysława (1834–1907) i Stanisława-Benedykta; „Anna z Wieszni” = Anna z Korsaków, wdowa po Stanisławie; „Władysław – Wiesznia” 1927 = zapis hipoteczny na zmarłym Władysławie (Obwieszczenia 82/1925, Monitor Polski 233/1937). Zostaje tylko Antoni (Planta-Murowana).'
where id = 48;
