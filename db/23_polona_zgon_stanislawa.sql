-- Porcja 23: Polona, 29.12.2026 17:55–18:20 – strony 2–13 „Nielubowicz”, 2–3 „Mutwica”, otwarte trafienia.
-- Dziennik: badania/polona/README.md.

insert into miejsce (id, nazwa, rodzaj, gmina, powiat, wojewodztwo, kraj, uwagi) values
  ('lukow', 'Łuków', 'miasto', null, 'powiat łukowski', 'województwo lubelskie', 'Polska',
   'W 1911 r. gubernia siedlecka; stacja kolei nadwiślańskiej (linia Warszawa – Brześć). Tu 7.03.1911 zmarł w pociągu Stanisław Benedykt Tukalski-Nielubowicz.');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('polona:3e76e633-64be-4617-acd4-3f04d756c5db:s5', 'wzmianka prasowa',
   'Słowo (Warszawa) R. 30, nr 67 (8 III 1911), s. 5: „Nagły zgon w pociągu”', 1911, null, null, 'Łuków', 'polski',
   '{"tekst":"Wczoraj w południe na stacji Łuków zmarł nagle Stanisław Tukalski-Nielubowicz, lat 46, właściciel majątku Mutwica, w gub. mińskiej. Zwłoki pozostawiono na stacji.","dzial":"Gub. siedlecka","kopie":["Nowa Gazeta R. 6, nr 109 (8 III 1911): „zmarł nagle podróżny pociągu pocztowego, Stanisław Tukalski-Nielubowicz, lat 46, właściciel dóbr Mutwica”","Kurjer Polski R. 14, nr 67 (8 III 1911), s. 2: „na stacji … Kolei nadwiślańskiej zmarł nagle 46-letni Stanisław Tukalski-Nielubowicz, właściciel majątku Mutwica”"]}',
   'https://polona.pl/item-view/3e76e633-64be-4617-acd4-3f04d756c5db?page=4', '2026-12-29 18:11+01', 'browser',
   'Odczyt z warstwy OCR (skan 5). „Wczoraj” względem numeru z 8 III 1911, więc zgon 7 III 1911 (nowy styl). Kopie w Nowej Gazecie i Kurjerze Polskim znane z wycinków wyszukiwarki.'),
  ('polona:62e3aeff-2195-4506-9ff7-ed39f69eef3e:s3', 'wzmianka prasowa',
   'Kuryer Poznański R. 14, nr 172 (31 VII 1885), s. 3: sprawozdanie Towarzystwa Naukowego Polaków Politechników w Dreźnie za półrocze letnie 1885', 1885, null, null, 'Drezno', 'polski',
   '{"tekst":"Nowy zarząd tworzą: Stanisław Tukalski-Nielubowicz, jako przewodniczący, Witold Korzon, jako sekretarz i skarbnik, Julian Makowski, jako bibliotekarz.","adres":"Wissensch. Verein polnischer Studenten am königl. Polytechnikum zu Dresden","inne_wzmianki":["Kuryer Poznański 168/1884 s. 2: Cyprian Jarochowski przewodniczący, Stanisław Tukalski-Nielubowicz sekretarz","Kuryer Poznański 57/1885 s. 2: Stanisław T.-N. sekretarz i skarbnik","Dziennik Poznański R. 27 nr 58 i 168 (1885), R. 28 nr 83 (11 IV 1886): przewodniczący"]}',
   'https://polona.pl/item-view/62e3aeff-2195-4506-9ff7-ed39f69eef3e?page=2', '2026-12-29 18:07+01', 'browser',
   'Pozostałe sprawozdania (1884–1886) znane z wycinków wyszukiwarki Polony.'),
  ('polona:64f2ca15-67e4-4ddf-b23e-90b7b5e1fcf0:s29', 'wzmianka prasowa',
   'Korporant R. 1, nr 6/7 (IX–X 1925), s. 29: ukonstytuowanie się organizacji akademickich przy P.S.G.W. w Cieszynie', 1925, null, null, 'Cieszyn', 'polski',
   '{"Miejscowy Komitet Akademicki":"wirylista: kol. Nielubowicz Hier.","Sąd Koleżeński":"wiceprezes: Nielubowicz H.","Korporacja Kujawia":"wiceprezes: Nielubowicz H.","Akademicki Związek Młodzieży Monarchistycznej, Koło Cieszyńskie":"prezes: kol. Nielubowicz H.","uczelnia":"Państwowa Szkoła Gospodarstwa Wiejskiego w Cieszynie"}',
   'https://polona.pl/item-view/64f2ca15-67e4-4ddf-b23e-90b7b5e1fcf0?page=28', '2026-12-29 18:14+01', 'browser', null),
  ('polona:1c1382b9-33ae-42a7-b140-7833bf49843f:s3', 'wzmianka prasowa',
   'Nowy Czas R. 4, nr 139 (26/27 XI 1942), s. 3: sprawozdanie Powiatowego Komitetu Opiekuńczego w Jędrzejowie', 1942, null, null, 'Jędrzejów', 'polski',
   '{"tekst":"opróżnione stanowisko referenta organizacyjnego po p. Stan. Godlewskim objął p. Hieronim Tukalski-Nielubowicz, który dokonał lustracji 12 Delegatur na terenie powiatu."}',
   'https://polona.pl/item-view/1c1382b9-33ae-42a7-b140-7833bf49843f?page=2', '2026-12-29 18:17+01', 'browser',
   'Gazeta wydawana pod okupacją (Kraków); komitet opiekuńczy RGO powiatu jędrzejowskiego (delegatury m.in. Mstyczów, Węgleszyn).'),
  ('polona:33d70377-42ec-46e0-ae8b-1d7184ff2003:s129', 'spis adresowy',
   'Informator: przewodnik handlowo-przemysłowy Cesarstwa Rossyjskiego, Królestwa Polskiego i Warszawy, wyd. 1 (1889/1890), s. 129: spis właścicieli majątków', 1890, null, null, 'Nienkowicze', 'polski',
   '{"wpis":"Tukalski-Nielubowicz I. B., maj. Nienkowicze pow. Piński gub. Mińska"}',
   'https://polona.pl/item-view/33d70377-42ec-46e0-ae8b-1d7184ff2003?page=372', '2026-12-29 18:20+01', 'browser',
   'Skan 373. Spis podaje inicjał imienia i inicjał odojcowski (np. „Tretijakow I. P.”), więc „I. B.” to zapewne Jan (Iwan) Benediktowicz.'),
  ('polona:be2508ad-f5ad-4c6b-befa-6b86d4375e14:s6', 'wzmianka prasowa',
   'Kurjer Warszawski R. 68, nr 147 (29 V 1888), s. 6: lista przyjezdnych', 1888, null, null, 'Warszawa', 'polski',
   '{"wpis":"Hotel Brühlowski: J. Tukalski-Nielubowicz obywatel z Pińska."}',
   'https://polona.pl/item-view/be2508ad-f5ad-4c6b-befa-6b86d4375e14?page=5', '2026-12-29 18:18+01', 'browser', null);

-- Stanisław Benedykt: zgon 7.03.1911 w Łukowie, ur. ok. 1864.
update osoba set zg_data = '1911-03-07', zg_miejsce = 'lukow', ur_rok = 1864, ur_okolo = true,
  uwagi = uwagi || ' Słowo 67/1911 (8 III 1911): „Wczoraj w południe na stacji Łuków zmarł nagle Stanisław Tukalski-Nielubowicz, lat 46, właściciel majątku Mutwica, w gub. mińskiej. Zwłoki pozostawiono na stacji” (też Nowa Gazeta i Kurjer Polski – zmarł jako podróżny pociągu pocztowego). '
  || 'Więc zm. 7.03.1911 w Łukowie, ur. ok. 1864–1865; pochowany pewnie w Pińsku (drzewo.txt). Zgadza się z hipoteką (zm. 1911, Mutwica). '
  || 'Trop drezdeński: Stanisław Tukalski-Nielubowicz w 1884–1886 sekretarz, a potem przewodniczący Towarzystwa Naukowego Polaków Politechników w Dreźnie – wiek (ok. 20 lat) pasuje, ale brak drugiego szczegółu, więc „niepewne”.'
where id = 'stanislaw-tukalski-nielubowicz';

update osoba set uwagi = uwagi
  || ' Korporant 6/7 (1925), s. 29 – P.S.G.W. w Cieszynie (zgodne z drzewo.txt: szkoła w Cieszynie 1926): „Nielubowicz Hier.” wirylista Miejscowego Komitetu Akademickiego, wiceprezes Sądu Koleżeńskiego i korporacji „Kujawia”, prezes koła cieszyńskiego Akademickiego Związku Młodzieży Monarchistycznej. '
  || '1931, 1937: z matką Anną współwłaściciel Mutwicy (Monitor Polski 85/1931, 233/1937 – wycinki). 1936: hodowla koni półkrwi angielskiej w Mutwicy (Gazeta Poleska 13/1936 – wycinek). '
  || '1942: „p. Hieronim Tukalski-Nielubowicz” referentem organizacyjnym Powiatowego Komitetu Opiekuńczego (RGO) w Jędrzejowie (Nowy Czas 139/1942) – po 1939 r. zapewne w Generalnym Gubernatorstwie; to trop do pytania, skąd rodzina przyszła do Koszalina.'
where id = 'hieronim-tukalski-nielubowicz';

update osoba set uwagi = uwagi
  || ' Kłosy 579/1876 (lista prenumeratorów „Klechd” Kolberga): „Niełubowicz Władysław, z Mutwicy” – wycinek; Władysław mieszkał w Mutwicy już w 1876 r.'
where id = 'wladyslaw-tukalski-nielubowicz';

update osoba set uwagi = uwagi
  || ' Kuryer Litewski 1825 (nr 111, 114, 115) i 1831–1832: „Benedykt Nielubowicz” podpisuje obwieszczenia sądu exdywizorskiego (1825 jako prezydujący, 1832 jako sędzia exdywizor) – wycinki.'
where id = 'benedykt-tukalski-nielubowicz';

update osoba set uwagi = uwagi
  || ' W 1937 r. nadal współwłaścicielka Mutwicy z Hieronimem („Tukalscy-Nielubowiczowie Anna, Hieronim – Mutwica”, Monitor Polski 233/1937 – wycinek).'
where id = 'anna-skorsak';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('polona:3e76e633-64be-4617-acd4-3f04d756c5db:s5', 'stanislaw-tukalski-nielubowicz', 'zmarły', 'prawdopodobne',
   'Imię i nazwisko, Mutwica w gub. mińskiej i rok 1911 zgodne z hipoteką 1926; wiek 46 lat.'),
  ('polona:62e3aeff-2195-4506-9ff7-ed39f69eef3e:s3', 'stanislaw-tukalski-nielubowicz', 'student, przewodniczący towarzystwa', 'niepewne',
   'Zgadza się imię, rzadkie nazwisko i wiek (ok. 20 lat w 1885), ale tekst nie podaje pochodzenia.'),
  ('polona:64f2ca15-67e4-4ddf-b23e-90b7b5e1fcf0:s29', 'hieronim-tukalski-nielubowicz', 'student P.S.G.W. w Cieszynie', 'prawdopodobne',
   'Imię (Hier.), nazwisko, Cieszyn i lata 1925–1926 zgodne z drzewo.txt.'),
  ('polona:1c1382b9-33ae-42a7-b140-7833bf49843f:s3', 'hieronim-tukalski-nielubowicz', 'referent organizacyjny komitetu opiekuńczego', 'niepewne',
   'Pełne imię i nazwisko się zgadzają (rzadkie połączenie), innych szczegółów brak.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update miejsce set uwagi = uwagi
  || ' 1889/1890: właściciel Nienkowicz „Tukalski-Nielubowicz I. B.” (Informator handlowo-przemysłowy, s. 129) – zapewne Jan Benedyktowicz.'
where id = 'nienkowicze';

update miejsce set uwagi = uwagi
  || ' 1876: Władysław „z Mutwicy” (Kłosy 579/1876). 1911: Stanisław „właściciel majątku Mutwica”. 1931 i 1937: Anna i Hieronim współwłaścicielami. Uwaga: w prasie wiele trafień dotyczy innych Mutwic (pod Włodawą, w gub. siedleckiej, w pow. brzeskim).'
where id = 'mutwica';

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026: Słowo 67/1911 – zm. 7.03.1911 na stacji Łuków, lat 46 (ur. ok. 1864–1865). Akt zgonu powinien być w parafii Łuków 1911 (Geneteka/metryki – sprawdzić), pochówek pewnie w Pińsku. Brak aktu chrztu i ślubu z Anną.'
where id = 43;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026: Informator handlowo-przemysłowy 1889/1890 s. 129 – „Tukalski-Nielubowicz I. B., maj. Nienkowicze” (inicjał odojcowski B. = Benedyktowicz?). Kurjer Warszawski 147/1888: „J. Tukalski-Nielubowicz obywatel z Pińska”. Wspiera to tezę, że Jan był synem Benedykta i właścicielem Nienkowicz.'
where id = 47;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026: Nienkowicze 1889/1890 w rękach „I. B.” (Jana?), 1914–1935 Kazimierza – Kazimierz może być synem Jana.'
where id = 48;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' Trop z prasy: Hieronim Tukalski-Nielubowicz w 1942 r. pracował w komitecie opiekuńczym RGO w Jędrzejowie (Nowy Czas 139/1942).'
where id = 8;

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet, status) values
  ('stanislaw-tukalski-nielubowicz', 'Akt zgonu Stanisława Benedykta Tukalskiego-Nielubowicza, zm. 7.03.1911 na stacji Łuków (lat 46).',
   'Geneteka: zgony 1911, parafia Łuków (gub. siedlecka) – akt poda rodziców, żonę i miejsce urodzenia. Pojedyncze wyszukiwanie co ≥120 s.', 1, 'otwarte');
