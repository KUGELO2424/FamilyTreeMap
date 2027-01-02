-- Porcja 136 (2.01.2027): „Urzędnicy Wielkiego Księstwa Litewskiego. Spisy, t. 8: Ziemia brzeska i województwo brzeskie
-- XIV–XVIII wiek” (red. A. Rachuba, Warszawa 2020; RCIN – otwarty dostęp). Spis podaje patronimik
-- „Jerzy Dymitrowicz Nielubowicz Tukalski (x Katarzyna Woynianka)”, pisarz grodzki piński 1643–1645 (Metryka Litewska 114, k. 334),
-- a osobno „Demetry (Dymitr) Tukalski (x Owdokia Olszewska)” – nominowany na podstarościego pińskiego w 1610 r.
-- Jerzy jest więc synem Dymitra, czyli bratem metropolity Józefa – łączymy ich w drzewie (pytanie 80).
-- Jerzy zmarł przed III 1656 (następca na urzędzie wojskiego „po † J. Nielubowiczu Tukalskim”).
-- Wynik ujemny: t. 6 (ziemia nowogródzka i woj. nowogródzkie z pow. wołkowyskim, Warszawa 2024) – żadnego Nielubowicza ani Tukalskiego;
-- linii pińskiej (Dymitr → Jerzy, metropolita) nadal nic nie łączy z wołkowyską (Stefan → Bartłomiej → … → Antoni).
-- Artykuł Ju. Mycyka o dokumentach metropolity (Труди Київської духовної академії 24, 2024) – o rodzinie nic.
-- Dzieło z 2020 r. chronione prawem autorskim: zapisujemy fakty i krótkie wpisy, bez skanów.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('opracowanie:urzednicy-wkl-8:pinsk', 'opracowanie',
   'Urzędnicy Wielkiego Księstwa Litewskiego. Spisy, t. 8: Ziemia brzeska i województwo brzeskie XIV–XVIII wiek, red. A. Rachuba, oprac. H. Lulewicz, T. Jaszczolt, A. Radaman i in., Warszawa 2020 – urzędnicy powiatu pińskiego: Tukalscy i Nielubowiczowie', 2020, null, null, 'Pińsk', 'polski',
   '{"1588_s279":"Demetry (Dymitr) Tukalski (x Owdokia Olszewska) – podstarości piński: nominacja 30 X 1610 po (rzekomo zmarłym) H. Terleckim (ML 89, k. 234v) – nie objął, bo Terlecki żył",
     "1404_s254":"Jerzy Dymitrowicz Nielubowicz Tukalski (x Katarzyna Woynianka) – pisarz grodzki piński: 30 XII 1643 (ML 114, k. 334), 8 VIII 1645 (AR XXIII 88)",
     "1568_s276":"Jerzy Nielubowicz Tukalski, wojski – podstarości piński: 19 IV 1649 (AWAK XVIII 370), 10 VII 1652 (NGABM, F. 694, inw. 5, nr 118, k. 9)",
     "1908_s321":"Jerzy Nielubowicz Tukalski, podstarości – wojski piński: nominacja 3 III 1649 po † T. Jelcu (ML 123, k. 118-v), ostatnio 22 V 1654 (LVIA, F. 447, inw. 22, nr 24, k. 21v)",
     "1909_s322":"Arnolf Giedroyć – wojski piński: nominacja III 1656 po † J. Nielubowiczu Tukalskim (MLKW 131, nr 324)",
     "1346_s247":"Jakub Tukalski – mostowniczy piński: 2 VII 1562 (Pinskije akty, s. 135, nr 96)",
     "1173_s225":"Stanisław Nielubowicz Tukalski – cześnik piński; synowie Julian, Antoni i Walenty 1748 (Uruski XII 91)",
     "indeks":"Tukalski: Demetry (Dymitr) niedoszły podstarości Pin. (1610); Jakub most. Pin. (1562). Tukalski Nielubowicz: Jerzy pis. gr. Pin. (1643–45), wojski (1649–54), psta. (1649–52); Stanisław cz. Pin. (a/l. 1748)"}',
   'Numery przed stroną to numery haseł w spisie. „N” – nominacja, „A” – awans, „†” – zmarły, „x” – żona, ML – Metryka Litewska (AGAD), AWAK – Akty Wileńskiej Komisji Archeograficznej, NGABM – Narodowe Archiwum Historyczne Białorusi w Mińsku, LVIA – Litewskie Państwowe Archiwum Historyczne.',
   'https://rcin.org.pl/ihpan//Content/233372/PDF/WA303_251773_I8762-8_Urzednicy-8.pdf', '{}', '2027-01-02 13:50+01', 'browser',
   'Repozytorium Cyfrowe Instytutów Naukowych (RCIN), otwarty dostęp; ISBN 978-83-65880-89-5. Strony książki = strona PDF minus 1. Dzieło chronione – bez skanów.'),
  ('opracowanie:urzednicy-wkl-6:brak-nielubowiczow', 'opracowanie',
   'Urzędnicy Wielkiego Księstwa Litewskiego. Spisy, t. 6: Ziemia nowogródzka i województwo nowogródzkie XIV–XVIII wiek, red. A. Rachuba, Warszawa 2024 – przeszukane pod kątem Nielubowiczów i Tukalskich (pow. wołkowyski, słonimski, nowogródzki)', 2024, null, null, 'Wołkowysk', 'polski',
   '{"wynik":"brak haseł Nielubowicz, Tukalski, Nelubowicz w tekście i indeksie (ok. 520 stron, pełny tekst)"}',
   null, 'https://rcin.org.pl/Content/244861/WA303_281586_I8762-6_Urzednicy-6.pdf', '{}', '2027-01-02 13:55+01', 'browser',
   'Wynik ujemny: wołkowyska linia (Stefan → Bartłomiej → Lenart → Melchior) nie piastowała urzędów ziemskich ani grodzkich w woj. nowogródzkim – a przynajmniej spis ich nie zna.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('opracowanie:urzednicy-wkl-8:pinsk', 'jerzy-nielubowicz-tukalski', 'wymieniony', 'pewne', 'Pisarz grodzki piński 1643–1645, podstarości 1649–1652, wojski piński 1649–1654; zm. przed III 1656.'),
  ('opracowanie:urzednicy-wkl-8:pinsk', 'jerzy-nielubowicz-tukalski', 'syn', 'prawdopodobne', 'Patronimik „Dymitrowicz” w spisie (za Metryką Litewską 114, k. 334) – syn Dymitra Tukalskiego, jedynego Dymitra w rodzie w tym czasie i powiecie.'),
  ('opracowanie:urzednicy-wkl-8:pinsk', 'dymitr-nielubowicz-tukalski', 'wymieniony', 'pewne', 'Demetry (Dymitr) Tukalski, żona Owdokia Olszewska; nominowany na podstarościego pińskiego 30 X 1610 (nie objął).'),
  ('opracowanie:urzednicy-wkl-8:pinsk', 'dymitr-nielubowicz-tukalski', 'ojciec', 'prawdopodobne', 'Ojciec Jerzego („Jerzy Dymitrowicz”).'),
  ('opracowanie:urzednicy-wkl-8:pinsk', 'eudoksja-olszewska', 'żona', 'pewne', 'Owdokia Olszewska, żona Dymitra Tukalskiego.'),
  ('opracowanie:urzednicy-wkl-8:pinsk', 'katarzyna-wojna', 'żona', 'pewne', 'Katarzyna Woynianka, żona Jerzego Dymitrowicza Nielubowicza Tukalskiego.'),
  ('opracowanie:urzednicy-wkl-8:pinsk', 'jakub-tukalski-1562', 'wymieniony', 'pewne', 'Mostowniczy piński 2 VII 1562.'),
  ('opracowanie:urzednicy-wkl-8:pinsk', 'stanislaw-tukalski-nielubowicz-czesnik', 'wymieniony', 'prawdopodobne', 'Cześnik piński (przed 1748), za Uruskim – spis nie podaje dat urzędowania.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

-- Jerzy – syn Dymitra. Matki spis nie podaje: Eudoksja była żoną Dymitra przed 1638, ale czy matką Jerzego (dorosłego już w 1643), nie wiadomo.
insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('jerzy-nielubowicz-tukalski', 'dymitr-nielubowicz-tukalski', 'prawdopodobne',
   'Urzędnicy WKL t. 8 (2020), hasło 1404, s. 254: „Jerzy Dymitrowicz Nielubowicz Tukalski (x Katarzyna Woynianka)”, za Metryką Litewską 114, k. 334 (30 XII 1643). Ten sam spis zna tylko jednego Dymitra Tukalskiego w pow. pińskim (hasło 1588, żona Owdokia Olszewska). Matka – nie wiadomo, czy Eudoksja.');

update malzenstwo set pewnosc = 'pewne',
  uwagi = uwagi || ' Porcja 136: potwierdza Urzędnicy WKL t. 8, hasło 1404 („x Katarzyna Woynianka”).'
  where a = 'jerzy-nielubowicz-tukalski' and b = 'katarzyna-wojna';

update osoba set pewnosc = 'pewne',
  uwagi = uwagi || ' Porcja 136: małżeństwo z Jerzym potwierdzają Urzędnicy WKL t. 8 (2020), hasło 1404 – „Jerzy Dymitrowicz Nielubowicz Tukalski (x Katarzyna Woynianka)”.'
  where id = 'katarzyna-wojna';

update osoba set zg_rok = 1655, zg_okolo = true,
  uwagi = uwagi || ' Porcja 136 (Urzędnicy WKL t. 8, Warszawa 2020): SYN DYMITRA – „Jerzy Dymitrowicz Nielubowicz Tukalski (x Katarzyna Woynianka)”, pisarz grodzki piński 30 XII 1643 (Metryka Litewska 114, k. 334) i 8 VIII 1645; podstarości piński 19 IV 1649 – 10 VII 1652; wojski piński z nominacji 3 III 1649 (po zmarłym T. Jelcu), ostatnio 22 V 1654. Zmarł przed marcem 1656 – wtedy wojskim mianowano Arnolfa Giedroycia „po † J. Nielubowiczu Tukalskim”. Brat metropolity Józefa (pytanie 80 – rozstrzygnięte).'
  where id = 'jerzy-nielubowicz-tukalski';

update osoba set
  uwagi = uwagi || ' Porcja 136 (Urzędnicy WKL t. 8, 2020): „Demetry (Dymitr) Tukalski (x Owdokia Olszewska)” – 30 X 1610 nominowany na podstarościego pińskiego po rzekomo zmarłym H. Terleckim (Metryka Litewska 89, k. 234v), ale urzędu nie objął, bo Terlecki żył. Spis NIE zna Dymitra jako wojskiego pińskiego – wojskim (1649–1654) był jego syn Jerzy („Jerzy Dymitrowicz”), więc informacja Wikipedii o „ojcu-wojskim” to zapewne pomylenie ojca z synem. Syn Jerzy dopisany do drzewa.'
  where id = 'dymitr-nielubowicz-tukalski';

update osoba set
  uwagi = uwagi || ' Porcja 136: brat Jerzy Dymitrowicz Nielubowicz Tukalski (pisarz grodzki, podstarości i wojski piński, zm. przed 1656) – Urzędnicy WKL t. 8.'
  where id = 'jozef-tukalski-nielubowicz-metropolita';

update osoba set
  uwagi = uwagi || ' Porcja 136: Urzędnicy WKL t. 8 (2020), hasło 1346 – mostowniczy piński 2 VII 1562 (Pinskije akty, s. 135, nr 96); innych urzędów ani krewnych spis nie podaje.'
  where id = 'jakub-tukalski-1562';

update osoba set
  uwagi = uwagi || ' Porcja 136: Urzędnicy WKL t. 8 (ziemia brzeska) i t. 6 (woj. nowogródzkie) nie znają Jana Nielubowicza. Pow. lidzki należał do woj. wileńskiego – marszałków lidzkich zawiera t. 1 spisów (woj. wileńskie, 2004), jeszcze niesprawdzony.'
  where id = 'jan-nielubowicz-marszalek-lidzki';

update pytanie set status = 'rozwiazane',
  wynik = '2.01.2027 (porcja 136): Urzędnicy WKL t. 8 (RCIN, 2020), hasło 1404 – „Jerzy Dymitrowicz Nielubowicz Tukalski (x Katarzyna Woynianka)”, za Metryką Litewską 114, k. 334. Jerzy był synem Dymitra, a więc bratem metropolity Józefa. Urzędy: pisarz grodzki piński 1643–1645, podstarości 1649–1652, wojski 1649–1654; zm. przed III 1656. Dymitr nie był wojskim – w 1610 r. dostał tylko nominację na podstarościego, której nie objął. Czy Ostrowicze i Mutwica to jedne dobra – dalej nie wiadomo.'
  where id = 80;

update pytanie set
  jak_sprawdzic = jak_sprawdzic || ' Porcja 136: Urzędnicy WKL t. 8 (ziemia brzeska, 2020) – w rodzie pińskim Dymitr (niedoszły podstarości 1610) i syn Jerzy; Stefana ani Bartłomieja brak. T. 6 (woj. nowogródzkie z pow. wołkowyskim, 2024) – żadnego Nielubowicza. Źródła z epoki nadal nie łączą obu linii; został herbarz z 1757 r., który je rozdziela.'
  where id = 78;

update pytanie set
  jak_sprawdzic = jak_sprawdzic || ' Porcja 136: pow. lidzki należał do woj. wileńskiego – potrzebny t. 1 spisów (woj. wileńskie, 2004) – jeszcze niesprawdzony; t. 6 i t. 8 Jana nie znają.'
  where id = 81;
