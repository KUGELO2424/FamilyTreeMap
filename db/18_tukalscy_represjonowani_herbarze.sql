-- Porcja 18: linia Tukalskich-Nielubowiczów – Indeks Represjonowanych, herbarze na Polonie, Słownik geograficzny (29.12.2026 16:34–17:05).
-- Zgoda właściciela: „Wszystkie trzy / Po kolei, pojedyncze strony w tempie człowieka, wyniki do bazy”.
-- Logi: badania/represjonowani/README.md, badania/polona/README.md.

-- 1. Indeks Represjonowanych: Anna Tukalska-Nielubowicz, ur. 1875, deportowana 02.1940 z Pińska, zm. 26.09.1940 na zesłaniu w Kazachskiej SRR.
update osoba set
  pewnosc = 'prawdopodobne',
  ur_rok = 1875, ur_okolo = true,
  zg_data = '1940-09-26', zg_rok = 1940, zg_okolo = false,
  uwagi = 'Matka Hieronima. Według drzewo.txt w 1940 r. wywieziona do Kazachstanu i tam zmarła. '
       || 'Indeks Represjonowanych (IPN): Anna Tukalska-Nielubowicz, ur. 1875, deportowana w lutym 1940 r. z Pińska, '
       || 'zesłanie w Kazachskiej SRR od 02.1940 do 09.1940, zm. 26.09.1940 (miejsca zgonu indeks nie podaje). '
       || 'Źródło rekordu: ankieta wypełniona przez represjonowanego lub rodzinę, Archiwum IPN, daw. IR/9394, IPN BU 2894. '
       || 'Rok urodzenia z ankiety (zapewne z wieku), więc „około”. Uwaga: luty 1940 to pierwsza deportacja (osadnicy, służba leśna), '
       || 'która szła głównie na północ ZSRS; Kazachstan to raczej deportacja kwietniowa – data albo miejsce w ankiecie może być przybliżone.'
where id = 'anna-skorsak';

-- 2. Uruski: Nielubowicz h. Kościesza, przydomek Tukalski, ziemia pińska; Mateusz, sekretarz sejmu 1784.
update osoba set uwagi = uwagi
  || ' Uruski („Rodzina”, t. 12, 1915, s. 91, hasło NIELUBOWICZ h. KOŚCIESZA): „Mateusz, prawnik i historyk, sekretarz sejmu 1784 r., '
  || 'biegły w historyi, dopomagał Naruszewiczowi w zbieraniu materyałów do jego dziejów polskich”. Konstytucje sejmu grodzieńskiego 1784 '
  || 'podpisał „Mateusz Tukalski Nielubowicz, sekretarz sejmowy” (Polona, BN SD XVIII.3.1234). Zgadza się z Mateuszem z drzewo.txt '
  || '(1733–1796) co do imienia, podwójnego nazwiska i epoki; dat herbarz nie podaje. Ojcem mógł być Stanisław, cześnik piński, '
  || 'ale Uruski nie wymienia Mateusza wśród jego synów (Julian, Antoni, Walenty) – nie wpisuję.'
where id = 'mateusz-tukalski-nielubowicz';

update osoba set uwagi = uwagi
  || ' Ród: Nielubowicz h. Kościesza, „rusko-litewska rodzina, brała przydomek Tukalski, który często używała za nazwisko”, '
  || 'związana z powiatem pińskim (Uruski t. 12, s. 91).'
where id = 'hieronim-tukalski-nielubowicz';

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('ipn:indeks-represjonowanych:6d1aea16-66da-4a22-956d-afc300dcd51b', 'rejestr represjonowanych',
   'Indeks Represjonowanych: Anna Tukalska-Nielubowicz, ur. 1875', 1940, null, null, 'Pińsk', 'polski',
   '{"nazwisko":"Tukalska-Nielubowicz","imie":"Anna","rok_urodzenia":1875,"losy":[{"opis":"Deportacja","od":"1940-02","powiat":"Pińsk","miejscowosc":"Pińsk"},{"opis":"Zesłanie","od":"1940-02","do":"1940-09","kraj":"Kazachska SRR"},{"opis":"Śmierć","data":"1940-09-26"}],"zrodlo":"ankieta personalna, Archiwum IPN, daw. IR/9394, IPN BU 2894"}',
   'https://indeksrepresjonowanych.pl/szczegoly/6d1aea16-66da-4a22-956d-afc300dcd51b', '2026-12-29 16:37+01', 'browser',
   'Wyszukiwanie: nazwisko zawiera „Tukalsk” – 3 rekordy, pozostałe dwa to Uksztukalskie (inne nazwisko). Plik: badania/represjonowani/tukalska-nielubowicz-anna.json.'),
  ('polona:ea059128-d4e2-409c-93ae-af348c78e2b2:s91', 'herbarz',
   'Uruski, Rodzina. Herbarz szlachty polskiej, t. 12 (1915), s. 91: Nielubowicz h. Kościesza', 1915, null, null, null, 'polski',
   '{"haslo":"NIELUBOWICZ h. KOŚCIESZA","przydomek":"Tukalski","osoby":["Stanisław, bojar ostryński 1514","Jan, marszałek Trybunału litewskiego 1589","Jan-Kazimierz i Jerzy, poseł piński, elekcja (druk: 1618)","Józef, biskup unicki mohylowski 1661, metropolita 1663","Jerzy, poseł piński 1698","Stanisław, cześnik piński; synowie Julian, Antoni (kapitan wojsk litewskich), Walenty 1748","Stanisław 1764","Mateusz, prawnik i historyk, sekretarz sejmu 1784, pomagał Naruszewiczowi","Julian, deputat szlachty pow. pińskiego 1802","Bazyli, syn Antoniego, w sądach pow. słonimskiego 1855"]}',
   'https://polona.pl/item-view/ea059128-d4e2-409c-93ae-af348c78e2b2?page=100', '2026-12-29 16:48+01', 'browser',
   'Odpis w badania/polona/README.md. Herbarz to źródło wtórne. Boniecki kończy się na „Ma” (t. 16), więc nie ma tego hasła.'),
  ('polona:c0ca70a3-736e-42c2-b90c-4a7a218e9e5f', 'druk urzędowy',
   'Konstytucye seymu wolnego ordynaryinego grodzienskiego 1784 – podpis sekretarza sejmowego', 1784, null, null, 'Grodno', 'polski',
   '{"uwaga_katalogowa":"Konstytucje podpis. Mateusz Tukalski Nielubowicz, sekretarz sejmowy","sygnatura":"BN SD XVIII.3.1234"}',
   'https://polona.pl/preview/c0ca70a3-736e-42c2-b90c-4a7a218e9e5f', '2026-12-29 16:39+01', 'browser',
   'Odczytane z opisu katalogowego BN; samego podpisu na skanie nie oglądałem.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('ipn:indeks-represjonowanych:6d1aea16-66da-4a22-956d-afc300dcd51b', 'anna-skorsak', 'represjonowany', 'prawdopodobne',
   'Imię, rzadkie podwójne nazwisko, Pińsk, rok 1940, Kazachstan i zgon na zesłaniu zgadzają się z drzewo.txt. Rok urodzenia 1875 pasuje do syna z 1902.'),
  ('polona:ea059128-d4e2-409c-93ae-af348c78e2b2:s91', 'mateusz-tukalski-nielubowicz', 'wymieniony', 'prawdopodobne',
   'Mateusz Nielubowicz (Tukalski), sekretarz sejmu 1784 – imię, nazwisko i epoka zgadzają się z drzewo.txt.'),
  ('polona:c0ca70a3-736e-42c2-b90c-4a7a218e9e5f', 'mateusz-tukalski-nielubowicz', 'wymieniony', 'prawdopodobne',
   'Podpis „Mateusz Tukalski Nielubowicz, sekretarz sejmowy” pod konstytucjami 1784.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

-- Pytania
update pytanie set status = 'rozwiazane',
  wynik = 'Indeks Represjonowanych (29.12.2026): deportacja 02.1940 z Pińska, zesłanie Kazachska SRR, zm. 26.09.1940. '
       || 'Miejsca zgonu brak. Szczegóły może mieć ankieta IR/9394 w Archiwum IPN (IPN BU 2894) – osobne pytanie.'
where osoba = 'anna-skorsak' and tresc like 'Deportacja Anny%';

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026: Uruski t. 12 s. 91 i Konstytucje 1784 potwierdzają Mateusza Tukalskiego-Nielubowicza, sekretarza sejmu 1784, historyka '
  || '(współpracownik Naruszewicza). Herbarz nie podaje dat ani dzieci. Dalej: Polski Słownik Biograficzny lub Estreicher (biogram), '
  || 'akta legitymacji szlachectwa Nielubowiczów-Tukalskich w Heroldii (NIAB Mińsk, LVIA Wilno, RGIA Petersburg) – linia Mateusz → Benedykt → Władysław.'
where osoba = 'mateusz-tukalski-nielubowicz';

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026: radzima.net zna też chutor Mutwica w gm. Ołtusz, pow. brzeski (dziś obwód brzeski, Białoruś) – parafie tylko w płatnej wersji. '
  || 'Mutwica w bazie (rejon warasski, dawniej pow. piński) pasuje lepiej do Pińska, ale to nie jest jeszcze pewne. '
  || 'Słownik geograficzny (dir.icm.edu.pl) pokazał stronę „Sprawdzamy, czy nie jesteś botem!” z kodem 403 – przerwałem; '
  || 'hasło Mutwica (t. VI) może otworzyć właściciel.'
where osoba = 'hieronim-tukalski-nielubowicz' and tresc like 'Akt urodzenia (chrztu) Hieronima%';

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026: Wikisource nie ma haseł Słownika geograficznego Jenkowicze, Jeńkowicze ani Jankowicze; radzima.net zna Jankowicze tylko w pow. stołpeckim. '
  || 'Słownik geograficzny na dir.icm.edu.pl pokazał kontrolę „czy nie jesteś botem” (403) – przerwałem, sprawdzi właściciel (t. III, „Jeńkowicze”/„Jenkowicze”).'
where osoba = 'wladyslaw-tukalski-nielubowicz';

insert into pytanie (osoba, tresc, jak_sprawdzic, priorytet) values
  ('anna-skorsak', 'Ankieta Indeksu Represjonowanych o Annie (IR/9394, IPN BU 2894): kto ją wypełnił, miejsce zesłania, miejsce zgonu, panieńskie nazwisko, rodzice.',
   'Archiwum IPN, wniosek o udostępnienie (składa właściciel). Ankietę mogła wypełnić rodzina, np. Hieronim.', 2),
  ('mateusz-tukalski-nielubowicz', 'Biogram Mateusza Tukalskiego-Nielubowicza, sekretarza sejmu 1784 i historyka: daty urodzenia i zgonu, żona, dzieci (Benedykt?).',
   'Polski Słownik Biograficzny (hasło Tukalski-Nielubowicz, o ile tom już wyszedł), Estreicher, literatura o Naruszewiczu i jego współpracownikach.', 2);
