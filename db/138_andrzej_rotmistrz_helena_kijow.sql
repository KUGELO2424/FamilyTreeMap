-- Porcja 138 (2.01.2027): pełny tekst Internet Archive (kolekcje Jagiellońskiej Biblioteki Cyfrowej i ogłoszeń Senatu).
-- 1) Ogłoszenia Senatu (Sankt Petersburg) 1836, t. 3: 19 III 1836 w Mińsku kupno przez „rotmistrza województwa
--    nowogródzkiego Andrzeja Tukalskiego-Nielubowicza” 9 dusz i 18 morgów ziemi przy majątku Gacie (pow. borysowski)
--    od mierniczego mińskiego Józefa Jolendy – nowa osoba, rodzice i potomkowie nieznani (pytanie 92).
-- 2) Głos Narodu 1917 nr 43: „Helena Tukalska-Nielubicz w Kijowie” pyta o mieszkanie w Warszawie (ul. Polna 64).
-- 3) Wieś i Dwór 1913 nr 4: klacz „Bajaderka” ze „stajni droblińskiej p. Tukalskiego-Nielubowicza” (Droblin – majątek
--    Aleksandra i Heleny, porcja 82).
-- 4) Hieronim: obwody łowieckie 1929 (Poleski Dziennik Wojewódzki 4/1929), „Maj. Mutwica i Weszna” (Lot Polski 9/1930),
--    medale na wystawach w Brześciu 1937 i 1938 (Kurjer Wileński 246/1937, 246a/1938).
-- 5) Lichinicze (pow. wołkowyski): 1924–1936 własność Chodakowskich, potem Stanisławy Grabowskiej, w 1936 przejęte przez
--    bank (Obwieszczenia Publiczne 78/1924, 87/1928; sprawozdanie banku za 1936) – Helena T.-N. mogła je nabyć dopiero po 1936 r.

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, tlumaczenie, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('ia:senat-ogloszenia:1836:t3-andrzej', 'obwieszczenie prasowe',
   'Сенатскія объявленія по казеннымъ и судебнымъ дѣламъ 1836, t. 3: wypisy z ksiąg Mińskiej Izby Cywilnej – kupno z 19 III 1836', 1836, null, null, 'Mińsk', 'rosyjski',
   '{"tekst":"1836 года Марта 19. Совершена купчая, отъ Минскаго Землемѣра Осипа Іоленды, Ротмистру Новогрудскаго Воеводства Андрею Тукальскому-Нелюбовичу, на проданныхъ первымъ послѣднему 9 человѣкъ рѣшеніемъ Таксаторско-экздивизорскаго Янушевскаго Суда выдѣленныхъ, по же 18 морговъ земли при имѣніи Гаци, въ Борисовскомъ уѣздѣ состоящемъ, за 1,000 руб. ассигнаціями. Купчая крѣпость писана на листѣ 5-ти рублеваго достоинства; пошлинъ съ суммы взыскано 10 руб. и страничныхъ 10 руб. ассигнаціями."}',
   '19 marca 1836 r. zawarto akt kupna: mierniczy miński Józef Jolenda sprzedał rotmistrzowi województwa nowogródzkiego Andrzejowi Tukalskiemu-Nielubowiczowi 9 ludzi (chłopów) wydzielonych wyrokiem taksatorsko-exdywizorskiego sądu w sprawie Januszewskich oraz 18 morgów ziemi przy majątku Gacie w powiecie borysowskim, za 1000 rubli w asygnatach.',
   'https://archive.org/details/SPBSenateAnnouncementsStateMatters', '{}', '2027-01-02 15:10+01', 'browser',
   'Internet Archive, kolekcja SPBSenateAnnouncementsStateMatters, plik „1836.St.PetersburgSenateAnnouncementsOnStateGovernmentalAndJudicialMattersVolume3” (pełny tekst; OCR słaby, tekst poprawiony ręcznie). Tytuł „rotmistrz województwa nowogródzkiego” to godność honorowa z czasów I Rzeczypospolitej (przed 1795) albo jej późniejsze tytularne użycie.'),
  ('ia:glos-narodu:1917:43', 'wzmianka prasowa',
   'Głos Narodu (Kraków) 1917 nr 43, rubryka „Korespondencya rozdzielonych” (przez Danię i Szwecję)', 1917, null, null, 'Kraków', 'polski',
   '{"tekst":"Helena Tukalska-Nielubicz w Kijowie prosi p. Zofię Rodziewiczową i Amelcię w Warszawie, Polna ulica 64, o wiadomość tą samą drogą, jak się im powodzi i co się dzieje z naszem mieszkaniem i rzeczami."}',
   null, 'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS000046_1917_043a_P', '{}', '2027-01-02 15:20+01', 'browser',
   'Jagiellońska Biblioteka Cyfrowa przez Internet Archive. „Nielubicz” – błąd druku.'),
  ('ia:wies-i-dwor:1913:4', 'wzmianka prasowa',
   'Wieś i Dwór. Dwutygodnik ilustrowany R. 2, 1913, nr 4, s. 24: podpis pod fotografią', 1913, null, null, 'Warszawa', 'polski',
   '{"tekst":"Nagrodzona na wystawie klacz 3 letnia „Bajaderka” po Batorym. Stajnia Droblińska p. Tukalskiego-Nielubowicza."}',
   null, 'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS082393_1913_004', '{}', '2027-01-02 15:25+01', 'browser', null),
  ('ia:poleski-dz-woj:1929:4', 'druk urzędowy',
   'Poleski Dziennik Wojewódzki 1929 nr 4: wykaz obwodów łowieckich powiatu pińskiego', 1929, null, null, 'Brześć nad Bugiem', 'polski',
   '{"gmina_moroczno":"Kazimierz Tukalski-Nielubowicz (obwód w gminie Moroczno)","gmina_wiczowka":"Heronim Tukalski-Nielubowicz – 1205 ha"}',
   null, 'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS003504_1929_004', '{}', '2027-01-02 15:30+01', 'browser', null),
  ('ia:lot-polski:1930:9', 'wzmianka prasowa',
   'Lot Polski R. 8, 1930, nr 9: lista majątków poleskich – członków-ofiarodawców LOPP', 1930, null, null, 'Warszawa', 'polski',
   '{"mutwica":"Maj. Mutwica i Weszna, poczta Moroczno na Polesiu – Hieronima Tukalskiego-Nielubowicza, gospodarstwo rolne, budowlane i leśne","nienkowicze":"Majątek Nieńkowicze, poczta Moroczno k/Pińska – Kazimierza Nielubowicza, gospodarstwo rolne i leśne"}',
   null, 'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS050993_1930_009', '{}', '2027-01-02 15:35+01', 'browser', null),
  ('ia:kurjer-wilenski:1937-1938:targi', 'wzmianka prasowa',
   'Kurjer Wileński 1937 nr 246 i 1938 nr 246a: nagrody wystawy (targów) w Brześciu nad Bugiem', 1937, null, null, 'Wilno', 'polski',
   '{"1937":"Srebrny medal: … Krasicki Józef, H. Tukalski-Nielubowicz i Ławrow Teodor.","1938":"Złote medale otrzymały następujące firmy i osoby: … Fr. [tak w druku] Tukalski-Nielubowicz — za oborę …"}',
   null, 'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS001748_1937_246', '{}', '2027-01-02 15:40+01', 'browser',
   'Drugi numer: https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS001748_1938_246a (numer skonfiskowany). „Fr.” w 1938 r. to zapewne błąd składu albo OCR zamiast „H.” – innego Tukalskiego-Nielubowicza z takim inicjałem na Polesiu nie znamy.'),
  ('ia:lichinicze:1924-1936', 'obwieszczenie hipoteczne',
   'Dobra Lichinicze vel Lechinicze (pow. wołkowyski) 1924–1936: Obwieszczenia Publiczne 78/1924 i 87/1928, sprawozdanie banku ziemskiego za 1936', 1928, null, null, 'Grodno', 'polski',
   '{"1924":"dobra ziemskie Lichinicze vel Lechinicze w pow. Wołkowyskim, po sprzedażach 311 dzies., własność [Stef]ana Chodakowskiego (hip. 1301)","1928":"licytacja 6 II 1929 na zaspokojenie należności Stanisławy Grabowskiej – dobra należą do Stefana Chodakowskiego, 311 dzies. 898 sąż. (273,47 ha)","1936":"nieruchomości przeszłe na własność Banku: Grabowska Stanisława – Lechinicze vel Lichinicze, pow. wołkowyski"}',
   null, 'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS019313_67770394', '{}', '2027-01-02 15:00+01', 'browser',
   'Inne: https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS019313_67783114, https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS094692_1936. Tukalskich-Nielubowiczów w tych ogłoszeniach brak.');

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, ur_rok, ur_okolo, zg_rok, zyje, rod, pewnosc, uwagi) values
  ('andrzej-tukalski-nielubowicz-rotmistrz', 'Andrzej', 'Tukalski-Nielubowicz', null, 'M', 1765, true, null, false, '{tukalski}', 'pewne',
   'Porcja 138: „Rotmistrz województwa nowogródzkiego Andrzej Tukalski-Nielubowicz” – 19 III 1836 w Mińsku kupił od mierniczego Józefa Jolendy 9 chłopów i 18 morgów ziemi przy majątku Gacie w pow. borysowskim (Ogłoszenia Senatu 1836, t. 3). Tytuł z czasów I Rzeczypospolitej sugeruje urodzenie najpóźniej ok. 1775 – rok 1765 to szacunek. Nie występuje u Czeppe ani w drzewie linii pińskiej; województwo nowogródzkie obejmowało pow. słonimski i wołkowyski, gdzie żyła linia Walentego (cześnika żytomierskiego) i Wawrzyńca (wywód 1817). Może krewny Aloizego, regenta mińskiego 1823–1829 (ten sam sąd w Mińsku) – niesprawdzone (pytanie 92).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('ia:senat-ogloszenia:1836:t3-andrzej', 'andrzej-tukalski-nielubowicz-rotmistrz', 'kupujący', 'pewne', 'Nabywca 9 dusz i 18 morgów przy Gaciach, pow. borysowski, 19 III 1836.'),
  ('ia:glos-narodu:1917:43', 'helena-mlodzianowska', 'wzmianka', 'prawdopodobne', '„Helena Tukalska-Nielubicz w Kijowie” w 1917 r., z mieszkaniem w Warszawie – jedyna znana Helena T.-N. tego pokolenia; Aleksander i Helena mieli majątek Droblin pod Białą (ziemia siedlecka), blisko Warszawy.'),
  ('ia:wies-i-dwor:1913:4', 'aleksander-tukalski-nielubowicz', 'właściciel', 'prawdopodobne', 'Stajnia w Droblinie „p. Tukalskiego-Nielubowicza” – Droblin był w 1911 r. majątkiem Aleksandra i Heleny (Kurjer Warszawski 293/1911).'),
  ('ia:poleski-dz-woj:1929:4', 'kazimierz-tukalski-nielubowicz', 'właściciel', 'pewne', 'Obwód łowiecki w gminie Moroczno.'),
  ('ia:poleski-dz-woj:1929:4', 'hieronim-tukalski-nielubowicz', 'właściciel', 'pewne', '„Heronim Tukalski-Nielubowicz” – obwód łowiecki 1205 ha w gminie Wiczówka.'),
  ('ia:lot-polski:1930:9', 'hieronim-tukalski-nielubowicz', 'właściciel', 'pewne', '„Maj. Mutwica i Weszna” – Hieronima Tukalskiego-Nielubowicza.'),
  ('ia:lot-polski:1930:9', 'kazimierz-tukalski-nielubowicz', 'właściciel', 'pewne', '„Majątek Nieńkowicze – Kazimierza Nielubowicza”.'),
  ('ia:kurjer-wilenski:1937-1938:targi', 'hieronim-tukalski-nielubowicz', 'wystawca', 'prawdopodobne', '„H. Tukalski-Nielubowicz” – srebrny medal 1937; „Fr. Tukalski-Nielubowicz – za oborę” – złoty medal 1938 (inicjał zapewne zniekształcony).'),
  ('ia:lichinicze:1924-1936', 'helena-mlodzianowska', 'wzmianka', 'niepewne', 'Dowód negatywny: w latach 1924–1936 Lichinicze nie należały do Tukalskich-Nielubowiczów; „Helena T.-N.” z wykazu 1939 r. mogła je nabyć dopiero po 1936 r.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set
  uwagi = uwagi || ' Porcja 138: Głos Narodu 43/1917 – „Helena Tukalska-Nielubicz w Kijowie” prosi Zofię Rodziewiczową w Warszawie (ul. Polna 64) o wiadomość o „naszem mieszkaniu i rzeczach” – w czasie wojny w Kijowie, przedtem mieszkanie w Warszawie (prawdopodobnie ona). Lichinicze: do 1936 r. własność Chodakowskich i Grabowskiej, więc jeśli wykaz 1939 r. dotyczy jej, nabyła je po 1936 r.'
  where id = 'helena-mlodzianowska';

update osoba set
  uwagi = uwagi || ' Porcja 138: Wieś i Dwór 4/1913 – nagrodzona klacz „Bajaderka” ze „stajni droblińskiej p. Tukalskiego-Nielubowicza” (hodowla koni w Droblinie).'
  where id = 'aleksander-tukalski-nielubowicz';

update osoba set
  uwagi = uwagi || ' Porcja 138: obwód łowiecki 1205 ha w gm. Wiczówka (Poleski Dziennik Wojewódzki 4/1929); „Maj. Mutwica i Weszna, poczta Moroczno” – gospodarstwo rolne, budowlane i leśne (Lot Polski 9/1930); srebrny medal na wystawie w Brześciu 1937 i złoty „za oborę” 1938 (Kurjer Wileński 246/1937, 246a/1938).'
  where id = 'hieronim-tukalski-nielubowicz';

insert into pobyt (osoba, miejsce, rok_od, rok_do, rodzaj, opis, pewnosc, zrodlo) values
  ('helena-mlodzianowska', 'kijow', 1917, 1917, 'mieszkanie', 'w Kijowie w czasie wojny (mieszkanie w Warszawie pozostawione)', 'prawdopodobne', 'Głos Narodu 43/1917'),
  ('helena-mlodzianowska', 'warszawa', null, 1915, 'mieszkanie', 'mieszkanie w Warszawie przed ewakuacją', 'niepewne', 'Głos Narodu 43/1917 (pytanie o „nasze mieszkanie i rzeczy”)'),
  ('aleksander-tukalski-nielubowicz', 'droblin', 1913, 1913, 'praca', 'stajnia w Droblinie – hodowla koni', 'prawdopodobne', 'Wieś i Dwór 4/1913'),
  ('hieronim-tukalski-nielubowicz', 'wiesznia', 1930, 1930, 'inne', '„Maj. Mutwica i Weszna” – gospodarstwo rolne, budowlane i leśne', 'pewne', 'Lot Polski 9/1930');

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (92, 'andrzej-tukalski-nielubowicz-rotmistrz',
   'Kim był Andrzej Tukalski-Nielubowicz, rotmistrz województwa nowogródzkiego, który w 1836 r. kupił ziemię przy Gaciach w pow. borysowskim? Czy to ojciec lub krewny Aloizego, regenta mińskiego?',
   'Księga wywodowa szlachty gub. mińskiej (NGAB f. 319) – Tukalscy-Nielubowiczowie zatwierdzeni 1833 (cz. 6); wywód Walentego i jego potomków (NGAB f. 319 op. 2 nr 2225, u Czeppe); Kuryer Litewski 1820–1840 (hasło „Gacie”); Słownik geograficzny (Gacie, pow. borysowski).',
   2, 'otwarte');
