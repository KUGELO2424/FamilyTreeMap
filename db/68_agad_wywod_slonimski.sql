-- Porcja 68 (30.12.2026): AGAD 1/399/0/-/468 „Nielubowicze Tukalscy h. Kościesza” (szukajwarchiwach, jednostka 25161520, 34 skany)
-- oraz antologia KARTY „Czas ziemiaństwa” z fragmentem wspomnień Hieronima.
-- Jednostka AGAD to papiery rodziny prof. Jana Nielubowicza (chirurg, ur. 1915, syn Kazimierza), przekazane w 1992 r.:
--   s. 1–8 rękopis (fotokopia) wywodu szlachectwa z 17.11.1817 przed Deputacją Wywodową Guberni Litewsko-Grodzieńskiej,
--   s. 9–16 odpis maszynowy z 8.08.1984 (Urle), s. 17–19 formularny spisok (pradziadek prof. Jana), s. 21–30 drzewo z 1992 r.,
--   s. 32–34 notatki rodziny („MEM”, „MEM 2”). Identyfikatory skanów: badania/skany/agad-1-399-468-hashe.txt.
-- Linia wywodu (powiaty słonimski i wołkowyski) NIE jest linią pińską Antoniego (1704–1784). Jedyny punkt styku: Mateusz.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, pobrano, tryb_pozyskania, uwagi) values
  ('agad:1-399-0-468', 'wywód szlachectwa',
   'Nielubowicze Tukalscy h. Kościesza – wywód szlachectwa 1817 (Deputacja Grodzieńska) z odpisem 1984 i drzewem 1992 (AGAD 1/399/0/-/468)',
   1817, null, null, 'Grodno', 'polski',
   '{"sygnatura":"AGAD 1/399/0/-/468","daty":"1817–1859, 1992","skany":34,
     "wywod":["Protoplasta: Kazimierz Tukalski Nielubowicz (XVI–XVII w.), posesor zastawny pułwłóczka Draguno(wszczyzna) w pow. wołkowyskim, ∞ Anna Wasilewska (1. żona Zuzanna z Ambroszkiewiczów)",
              "Adam Kazimierzowicz, metryka chrztu 1625 (parafia Porzecze), ∞ Johanna Rafałowiczówna, folwark Leski w pow. wołkowyskim",
              "Wawrzyniec Adamowicz, chrzest 21.12.1659 (Porzecze), ∞ Róża Pawłowiczówna",
              "Synowie Wawrzyńca: Jan (chrz. 30.10.1704) ∞ Urszula Porwanecka; Jan-Aleksander (chrz. 8.05.1707) ∞ Petronela Mizgier; Mateusz (chrz. 20.05.1747 – w drzewie 1992 z „(?)”)",
              "„Mateusz był Sekretarzem Kommissyi Skarbu Oboyga Narodów” – excerpt postanowienia Komisji (Przecławski na poborcę podatków W.Ks.Lit.) z jego podpisem, 31.03.1792, aktykowany 8.06.1792 w sądzie ziemskim oszmiańskim; „niezostawił potomstwa”",
              "Dalej linie Jana (Antoni ur. 1753, Karol ur. 1748 → Joachim, Józef, Jan, Ignacy, Wincenty) i Jana-Aleksandra (Kazimierz ur. 4.03.1755, rotmistrz słonimski → Szymon, Adam, Aleksander, Ksawery, Jan); posiadłości Borowszczyzna (pow. słonimski) i Dzieszkowce (pow. wołkowyski)",
              "1832, 22 września: komisja „o odnodworcach i grażdanach” potwierdza szlachectwo Nielubowiczów Tukalskich: Joachima, Antoniego, Adama z braćmi"],
     "notatki_1992":["MEM: lista źródeł o Mateuszu – Diariusz sejmu grodzieńskiego 1784 (wyd. 1785), Encyklopedia Orgelbranda t. XIX s. 361 (życiorys pióra Sobieszczańskiego: sekretarz sejmu 1784, potem sekretarz skarbowy litewski), Dziennik Warszawski 1825 t. II (październik–grudzień) – rękopis Mateusza o wojnie szwedzkiej za Augusta II, M. Brandys „Nieznany książę Poniatowski” (Diariusz podróży 1784 w Ossolineum, s. 85); „ponadto informacji szukać: wg Hieronima”",
                     "MEM 2: „Pół wieku wspomnień” Hieronim Tukalski Nielubowicz, część I-a, „Ossolineum”"]}',
   'https://www.szukajwarchiwach.gov.pl/jednostka/-/jednostka/25161520', '2026-12-30 17:30+01', 'browser',
   'Odczyt z odpisu maszynowego (s. 9–16), z drzewa (s. 21) i notatek (s. 32–34); rękopis 1817 (s. 1–8) przejrzany tylko na s. 1. Czeppe uznała ten wywód za osobną gałąź – potwierdzam: inni przodkowie, inne powiaty. Rok chrztu Mateusza 1747 jest niemożliwy dla syna Wawrzyńca (ur. 1659), a funkcja (sekretarz Komisji Skarbu 1790–1793) należy do naszego Mateusza (chrz. 1745 Pińsk, syn Antoniego, miał dzieci) – wywód 1817 najpewniej dopisał go sobie bez związku genealogicznego. Skanów nie pobrano do serwisu.'),
  ('ksiazka:karta:czas-ziemianstwa', 'opracowanie',
   'Czas ziemiaństwa. Koniec XIX wieku – 1945 (Ośrodek KARTA, oprac. Anna Richter, wstępy Marcin Chorązki) – fragment wspomnień Hieronima Tukalskiego-Nielubowicza',
   null, null, null, 'Warszawa', 'polski',
   '{"wydawca":"Ośrodek KARTA","isbn":"978-83-65979-01-8","rozdzial":"Stawanie na nogi (1920–1939)","autorzy_rozdzialu":["Edward Woyniłłowicz","Hieronim Tukalski-Nielubowicz","Tadeusz Chwalibóg"],"partnerzy":"Polskie Towarzystwo Ziemiańskie, Domus Polonorum"}',
   'https://ksiegarnia.karta.org.pl', '2026-12-30 17:50+01', 'browser',
   'Znane tylko ze spisu treści e-booka (próbka bez tekstu). Treści fragmentu nie czytałem. Źródło tekstu (maszynopis w Kórniku rkp. 13556, „Pół wieku wspomnień” w Ossolineum lub zbiory KARTY) do ustalenia.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, v.osoba, v.rola, v.p::pewnosc, v.uz from (values
  ('agad:1-399-0-468', 'mateusz-tukalski-nielubowicz', 'wzmianka', 'niepewne',
   'Wywód słonimski 1817 przypisuje „Mateuszowi, sekretarzowi Komisji Skarbu Obojga Narodów” (dokument 31.03.1792) rodowód od Wawrzyńca i brak potomstwa. Funkcja i data pasują do naszego Mateusza (sekretarz Komisji Skarbowej 1790–1793), rodowód i bezdzietność – nie (chrzest 1745 w Pińsku, syn Antoniego, sześcioro dzieci).'),
  ('agad:1-399-0-468', 'hieronim-tukalski-nielubowicz', 'wzmianka', 'prawdopodobne',
   'Notatki rodziny prof. Jana Nielubowicza (1992): „informacji szukać wg Hieronima” i „Pół wieku wspomnień” Hieronima T.-N., cz. I, Ossolineum.'),
  ('ksiazka:karta:czas-ziemianstwa', 'hieronim-tukalski-nielubowicz', 'autor', 'prawdopodobne',
   'Spis treści: Hieronim Tukalski-Nielubowicz w rozdziale o ziemiaństwie 1920–1939. Inny Hieronim o tym nazwisku nie jest znany; nasz był synem właściciela Nienkowicz na Polesiu.')
) v(dok, osoba, rola, p, uz) join dokument d on d.klucz = v.dok;

insert into ciekawostka (osoba, temat, tytul, tresc, dokument, pewnosc)
select v.osoba, v.temat, v.tytul, v.tresc, d.id, v.pewnosc::pewnosc
from (values
  ('mateusz-tukalski-nielubowicz', 'Dokumenty', 'Pożyczony przodek',
   'W 1817 r. Nielubowiczowie Tukalscy z powiatów słonimskiego i wołkowyskiego udowadniali w Grodnie swoje szlachectwo. '
   || 'Do wywodu dołączyli dokument z 1792 r. podpisany przez Mateusza Nielubowicza, sekretarza Komisji Skarbu Obojga Narodów, i wpisali go jako syna swojego przodka Wawrzyńca, „który nie zostawił potomstwa”. '
   || 'Tymczasem sekretarzem tej komisji był w latach 1790–1793 nasz Mateusz z Pińska, syn Antoniego, ojciec sześciorga dzieci. '
   || 'Słonimska gałąź najpewniej „pożyczyła” sobie znanego krewniaka – nawet ich własne drzewo z 1992 r. stawia przy jego dacie urodzenia znak zapytania.',
   'niepewne'),
  ('hieronim-tukalski-nielubowicz', 'Rodzina', 'Wspomnienia w książce o ziemiaństwie',
   'Fragment wspomnień Hieronima Tukalskiego-Nielubowicza trafił do antologii Ośrodka KARTA „Czas ziemiaństwa. Koniec XIX wieku – 1945”, do rozdziału o latach 1920–1939, obok Edwarda Woyniłłowicza i Tadeusza Chwalibóga. '
   || 'Krewni z linii słonimskiej notowali w 1992 r., że jego „Pół wieku wspomnień” (część I) leży w Ossolineum.',
   'prawdopodobne')
) v(osoba, temat, tytul, tresc, pewnosc)
join dokument d on d.klucz = case when v.osoba = 'mateusz-tukalski-nielubowicz' then 'agad:1-399-0-468' else 'ksiazka:karta:czas-ziemianstwa' end;

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (62, 'hieronim-tukalski-nielubowicz', 'Co Hieronim napisał we wspomnieniach („Pół wieku wspomnień”, fragment w „Czasie ziemiaństwa”, KARTA)?',
   'Wypożyczyć lub kupić „Czas ziemiaństwa. Koniec XIX wieku – 1945” (Ośrodek KARTA, ISBN 978-83-65979-01-8) i przeczytać rozdział Hieronima (przypis źródłowy wskaże rękopis). Sprawdzić inwentarze rękopisów Ossolineum (część I „Pół wieku wspomnień”) i porównać z maszynopisem Kórnik rkp. 13556 (pytanie 44).', 1, 'otwarte'),
  (63, 'mateusz-tukalski-nielubowicz', 'Gdzie jest praca Mateusza o wojnie szwedzkiej za Augusta II, drukowana w „Dzienniku Warszawskim” 1825 (t. II, październik–grudzień)?',
   'Polona: Dziennik Warszawski 1825 t. II (BUW/BN sygn. 2g.1667?) – przejrzeć spisy treści numerów październik–grudzień; ewentualnie Orgelbrand t. XIX s. 361 (biogram Sobieszczańskiego). Pauza „czekaj polona”.', 3, 'otwarte');
