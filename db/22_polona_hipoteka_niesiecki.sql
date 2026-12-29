-- Porcja 22: Polona, ciąg dalszy (29.12.2026 17:41–17:50): strona 2 „Nienkowicze”, zapytania „Nielubowicz” (1154 trafienia, przejrzana strona 1)
-- i „Mutwica” (250 trafień, strona 1), Niesiecki-Bobrowicz t. 9. Dziennik: badania/polona/README.md.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('polona:a4cbe7cb-5916-42ff-a603-f131493b4c3c:s11', 'obwieszczenie hipoteczne',
   'Obwieszczenia Publiczne R. 10, nr 20 (10 III 1926), s. 11: wydział hipoteczny Sądu Okręgowego w Pińsku, regulacja hipoteki Mutwicy', 1926, null, null, 'Mutwica', 'polski',
   '{"organ":"Wydział hipoteczny sądu okręgowego w Pińsku","termin":"23 IX 1926","poz":7,"wnioskodawca":"Heronim-Jan Tukalski-Nielubowicz","majatek":"Mutwica, gm. Moroczno, pow. piński, 1247 dziesięcin","spadkodawcy":[{"imie":"Władysław Tukalski-Nielubowicz","zm":1907},{"imie":"Stanisław-Benedykt Tukalski-Nielubowicz","zm":1911}]}',
   'https://polona.pl/item-view/a4cbe7cb-5916-42ff-a603-f131493b4c3c?page=10', '2026-12-29 17:47+01', 'browser',
   'Wywołanie nieruchomości do pierwiastkowej regulacji hipoteki: majątek „pozostały po zmarłych w 1907 r. Władysławie … i w 1911 r. Stanisławie-Benedykcie Tukałskim-Nielubowiczu”. Odczyt z warstwy OCR, tekst czysty.'),
  ('polona:9f52151b-c248-4937-8411-dc1953428c12:s149', 'herbarz',
   'K. Niesiecki, Herbarz polski, wyd. J.N. Bobrowicz, t. 9 (Lipsk 1842), s. 148–149: Tukalscy Nielubowiczowie h. Kościesza', 1842, null, null, null, 'polski',
   '{"linia":"Stefan (pow. wołkowyski) → syn → Bartłomiej → Lenart ∞ Siewkowiczówna → Melchior ∞ Rodziewiczówna h. Łuk napięty → Stanisław → Antoni (kapitan w regimencie dragonii Królewicza, wojsko WKL), Walenty, Roch, Julian","stryjowie_stanislawa":"Kazimierz (syn Ludwik), Wacław, Piotr, Jan, Gabriel – siedziba w pow. wołkowyskim","pinsk":"Nielubowicz wojski piński, syn Anastazy (Józef) metropolita kijowski 1664"}',
   'https://polona.pl/item-view/9f52151b-c248-4937-8411-dc1953428c12?page=154', '2026-12-29 17:49+01', 'browser',
   'Dodatek Bobrowicza (z rękopisów), nie tekst Niesieckiego. Czeppe cytuje te strony (t. 9 s. 148–149). Skan 155.'),
  ('polona:614f6f51-5c86-4ff5-9721-aed510cdba66:s31', 'schematyzm diecezji',
   'Elenchus Ecclesiarum et Cleri Dioecesis Pinskensis 1928, s. 31: parafia Mutwica (Moroczno)', 1928, null, 'Mutwica (Moroczno)', 'Mutwica', 'łacina',
   '{"parafia":"Mutwica (Moroczno), ecclesia parochialis","proboszcz":"ks. Paweł Stepek","kaplica":"Mińkowicze (Nińkowicze?) murowana","wierni":500,"poczta":"Moroczno","wsie":"Wielkie i Małe Moroczno, Newel, Przekładniki, Sieńczyce, Komory, Chrapin, Łohica, Osowa, Wólka Rzeczycka, Rzeczyca, Ciołkowicze, Nowosiółki, Przywitówka, Wołczyce, Murawin, Nińkowicze, Mutwica, Czerniny, Pare"}',
   'https://polona.pl/item-view/614f6f51-5c86-4ff5-9721-aed510cdba66?page=32', '2026-12-29 17:48+01', 'browser',
   'Elenchus 1929–1932: „Moroczno (et Mutwica)”, nabożeństwa w plebanii, kościół w budowie (1930), drewniany pw. św. … (1931). Parafia rzymskokatolicka powstała więc dopiero w latach 20. XX w.');

-- Przodkowie Antoniego według Niesieckiego-Bobrowicza (zgodność: Uruski – Stanisław cześnik piński, synowie Julian, Antoni kapitan, Walenty; Czeppe – bracia Antoniego Roch i Walenty).
insert into osoba (id, imie, nazwisko, plec, zyje, rod, pewnosc, uwagi) values
  ('stanislaw-tukalski-nielubowicz-czesnik', 'Stanisław', 'Tukalski-Nielubowicz', 'M', false, '{tukalski}', 'prawdopodobne',
   'Ojciec Antoniego. Niesiecki-Bobrowicz t. 9 s. 149: syn Melchiora i Rodziewiczówny; synowie Antoni (kapitan w regimencie dragonii Królewicza, wojsko WKL), Walenty, Roch, Julian. '
   || 'Uruski t. 12 s. 91: „Po Stanisławie, cześniku pińskim, synowie: Julian, Antoni, kapitan wojsk litewskich, i Walenty 1748 r.” Czeppe: bracia Antoniego to Roch, Ignacy i Walenty (cześnik żytomierski). '
   || 'Zgadzają się imiona trzech synów i stopień Antoniego, więc „prawdopodobne”. Bracia Stanisława według Bobrowicza: Kazimierz (syn Ludwik), Wacław, Piotr, Jan, Gabriel – w pow. wołkowyskim. Ur. raczej ok. 1670–1680.'),
  ('melchior-tukalski-nielubowicz', 'Melchior', 'Tukalski-Nielubowicz', 'M', false, '{tukalski}', 'niepewne',
   'Niesiecki-Bobrowicz t. 9 s. 149: syn Lenarta i Siewkowiczówny; „wszedł w kontrakty małżeńskie” z Rodziewiczówną h. Łuk napięty (gniazdo w pow. oszmiańskim, też mińskim i żmudzkim); syn Stanisław. '
   || 'Jedyne źródło to dodatek Bobrowicza, więc „niepewne”. Imienia żony nie znamy.'),
  ('lenart-tukalski-nielubowicz', 'Lenart', 'Tukalski-Nielubowicz', 'M', false, '{tukalski}', 'niepewne',
   'Niesiecki-Bobrowicz t. 9 s. 149: syn Bartłomieja; żona z Siewkowiczów (imienia nie znamy); syn Melchior. Linia osiadła w pow. wołkowyskim.'),
  ('bartlomiej-tukalski-nielubowicz', 'Bartłomiej', 'Tukalski-Nielubowicz', 'M', false, '{tukalski}', 'niepewne',
   'Niesiecki-Bobrowicz t. 9 s. 149: wnuk Stefana, który „wziął fortunę w Wołkowyskim powiecie” (młodszy brat Mieczysława, marszałka lidzkiego); ojciec Bartłomieja nie ma imienia w tekście. Syn Lenart.');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('antoni-tukalski-nielubowicz', 'stanislaw-tukalski-nielubowicz-czesnik', 'prawdopodobne', 'Niesiecki-Bobrowicz t. 9 s. 149 i Uruski t. 12 s. 91; bracia Walenty i Roch zgodni z Czeppe.'),
  ('stanislaw-tukalski-nielubowicz-czesnik', 'melchior-tukalski-nielubowicz', 'niepewne', 'Niesiecki-Bobrowicz t. 9 s. 149.'),
  ('melchior-tukalski-nielubowicz', 'lenart-tukalski-nielubowicz', 'niepewne', 'Niesiecki-Bobrowicz t. 9 s. 149.'),
  ('lenart-tukalski-nielubowicz', 'bartlomiej-tukalski-nielubowicz', 'niepewne', 'Niesiecki-Bobrowicz t. 9 s. 149.');

update osoba set uwagi = replace(uwagi, 'możliwe, że to ten sam, ale niesprawdzone.',
  'Niesiecki-Bobrowicz (t. 9 s. 149) potwierdza: Antoni, kapitan w regimencie dragonii, syn Stanisława, bracia Walenty, Roch, Julian – więc to ten sam.')
where id = 'antoni-tukalski-nielubowicz';

-- Stanisław (ojciec Hieronima) i Hieronim: hipoteka Mutwicy 1926.
update osoba set imie = 'Stanisław Benedykt', zg_rok = 1911, pewnosc = 'prawdopodobne',
  uwagi = uwagi || ' Obwieszczenia Publiczne 20/1926 s. 11 (hipoteka Sądu Okręgowego w Pińsku): Mutwica, 1247 dziesięcin, „pozostały po zmarłych: w 1907 r. Władysławie … i w 1911 r. Stanisławie-Benedykcie Tukałskim-Nielubowiczu”, '
  || 'regulację wnosi Heronim-Jan. Zgadza się: rok zgonu Władysława (1907, Czeppe), Mutwica (miejsce urodzenia Hieronima) i Hieronim jako spadkobierca. Zm. 1911 (miejsce nieznane; według drzewo.txt pochowany w Pińsku). '
  || 'Drugie imię Benedykt – po dziadku. Trop: Stanisław T.-N., student w Dreźnie 1884–1886 (zob. pytanie).'
where id = 'stanislaw-tukalski-nielubowicz';

update osoba set imie = 'Hieronim Jan', pewnosc = 'prawdopodobne',
  uwagi = uwagi || ' Hipoteka 1926 (Obwieszczenia Publiczne 20/1926): „Heronim-Jan” – spadkobierca Mutwicy po Władysławie (zm. 1907) i Stanisławie-Benedykcie (zm. 1911). '
  || '1925: „Nielubowicz H.” / „Nielubowicz Hier.” wiceprezes w korporacji akademickiej (Korporant 6/7, 1925, s. 28 – wycinek). '
  || '1938: „Nielubowicz Hieronim, Mutwica” w Spisie członków Kresowego Związku Ziemian (s. 17, 31 – wycinek).'
where id = 'hieronim-tukalski-nielubowicz';

update rodzic set pewnosc = 'prawdopodobne', uzasadnienie = coalesce(uzasadnienie || ' ', '')
  || 'Hipoteka Mutwicy 1926: Hieronim-Jan spadkobiercą Stanisława-Benedykta (zm. 1911); w 1927 r. współwłaściciel z Anną.'
where dziecko = 'hieronim-tukalski-nielubowicz' and rodzic = 'stanislaw-tukalski-nielubowicz';

update rodzic set pewnosc = 'prawdopodobne', uzasadnienie = coalesce(uzasadnienie || ' ', '')
  || 'Hipoteka Mutwicy 1926: majątek po Władysławie (zm. 1907) i Stanisławie-Benedykcie (zm. 1911) – kolejni właściciele.'
where dziecko = 'stanislaw-tukalski-nielubowicz' and rodzic = 'wladyslaw-tukalski-nielubowicz';

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('polona:a4cbe7cb-5916-42ff-a603-f131493b4c3c:s11', 'hieronim-tukalski-nielubowicz', 'spadkobierca Mutwicy (wnioskodawca)', 'prawdopodobne',
   '„Heronim-Jan Tukalski-Nielubowicz” żąda regulacji hipoteki Mutwicy po Władysławie i Stanisławie-Benedykcie.'),
  ('polona:a4cbe7cb-5916-42ff-a603-f131493b4c3c:s11', 'stanislaw-tukalski-nielubowicz', 'zmarły 1911, właściciel Mutwicy', 'prawdopodobne',
   'Stanisław-Benedykt zm. 1911; po nim i po Władysławie pozostała Mutwica.'),
  ('polona:a4cbe7cb-5916-42ff-a603-f131493b4c3c:s11', 'wladyslaw-tukalski-nielubowicz', 'zmarły 1907, właściciel Mutwicy', 'prawdopodobne',
   'Władysław zm. 1907 – ten sam rok co u Czeppe (1834–1907).'),
  ('polona:9f52151b-c248-4937-8411-dc1953428c12:s149', 'antoni-tukalski-nielubowicz', 'syn Stanisława, kapitan dragonii', 'prawdopodobne',
   'Antoni, kapitan w regimencie dragonii Królewicza; bracia Walenty, Roch, Julian.'),
  ('polona:9f52151b-c248-4937-8411-dc1953428c12:s149', 'stanislaw-tukalski-nielubowicz-czesnik', 'ojciec Antoniego', 'prawdopodobne',
   'Stanisław, syn Melchiora i Rodziewiczówny, ojciec czterech synów.'),
  ('polona:9f52151b-c248-4937-8411-dc1953428c12:s149', 'melchior-tukalski-nielubowicz', 'ojciec Stanisława', 'niepewne', 'Genealogia Bobrowicza.'),
  ('polona:9f52151b-c248-4937-8411-dc1953428c12:s149', 'lenart-tukalski-nielubowicz', 'ojciec Melchiora', 'niepewne', 'Genealogia Bobrowicza.'),
  ('polona:9f52151b-c248-4937-8411-dc1953428c12:s149', 'bartlomiej-tukalski-nielubowicz', 'ojciec Lenarta', 'niepewne', 'Genealogia Bobrowicza.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

update miejsce set uwagi = uwagi
  || ' Hipoteka 1926: majątek ziemski Mutwica, gm. Moroczno, 1247 dziesięcin, po Władysławie (zm. 1907) i Stanisławie-Benedykcie (zm. 1911). '
  || 'Parafia rzymskokatolicka „Mutwica (Moroczno)” istnieje od lat 20. XX w. (Elenchus diecezji pińskiej 1928: proboszcz ks. Paweł Stepek, 500 wiernych); wcześniej najbliższa parafia to zapewne Pińsk. '
  || '1937: ochotnicza straż pożarna w Mutwicy, majątek dał budulec (Gazeta Poleska 48/1937, s. 7); majątek wystawiał bydło na Jarmarku Poleskim 1937.'
where id = 'mutwica';

update miejsce set uwagi = uwagi
  || ' Kazimierz T.-N. „z maj. Nienkowicze” w Wilnie w XII 1935 (Kurjer Wileński 349/1935, s. 8); w 1927 r. 110 ha z jego majątku do parcelacji (Warszawianka 8/1927, s. 5 – wycinek). '
  || 'Kolejne pożary we wsi: 1939 (Warszawski Dziennik Narodowy 208/1939; Polska Zbrojna 212/1939). Elenchus 1928: kaplica murowana w „Mińkowiczach” (pewnie Nińkowicze) w parafii Mutwica.'
where id = 'nienkowicze';

update pytanie set status = 'rozwiazane',
  wynik = 'Stanisław Benedykt (zm. 1911) i Anna (z d. Skorsak według drzewo.txt): hipoteka Mutwicy 1926 (Hieronim-Jan spadkobiercą Stanisława-Benedykta) i licytacja 1927 (Hieronim Jan i Anna współwłaścicielami). Akt chrztu nadal nieznany.'
where id = 7;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026 (Elenchus diecezji pińskiej 1928–1932): parafia rzymskokatolicka „Mutwica (Moroczno)” powstała dopiero w latach 20. XX w., więc w 1902 r. Mutwicę obsługiwała inna parafia – najpewniej Pińsk (NGAB f. 937).'
where id = 36;

update pytanie set jak_sprawdzic = jak_sprawdzic
  || ' 29.12.2026: zgon 1911 i drugie imię Benedykt z hipoteki Mutwicy (Obwieszczenia Publiczne 20/1926). Brak daty urodzenia i ślubu z Anną.'
where id = 43;
