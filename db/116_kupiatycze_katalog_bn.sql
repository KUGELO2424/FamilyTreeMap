-- Porcja 116 (31.12.2026)
-- a) „Киевская старина” 1904, t. 84 (marzec), artykuł o wierszowanym żywocie św. Makarego Owruckiego (s. 413 nn.):
--    Józef Nielubowicz-Tukalski igumenem kupiatyckim w 1645–1646 (skarga hieromnicha Palemona Jewniewicza, AWAK t. 3 s. 49),
--    pozostał nim do 1654 r., gdy został starszym monasteru Św. Ducha w Wilnie; za Kalnofojskim („Teraturgema”/„Paregon”, 1638):
--    „Dymitr Tukalski pochował swoje dzieci w krypcie cerkwi monasteru kupiatyckiego”, a rody Tukalskich i Tokarewskich
--    należą do woj. brzeskiego. 1 II 1674 metropolita uciekł z Kaniowa do Czehrynia; zm. 26 VII 1675.
-- b) Katalog BN (katalogi.bn.org.pl, 22 rekordy „Tukalski-Nielubowicz”): w zbiorach własnych BN – „Polesie. Utwór opisowy
--    w IV częściach” (1952, Rps akc. 8268), „Monografia większej własności ziemskiej powiatu pińskiego” (Radom 1966/1967,
--    114 k., Rps 18407 III), „Kronika korporacji akademickiej Kujawja” (ok. 1924–1965, ok. 300 k., Rps akc. 8713) oraz odpis
--    „Ostatniego kalendarzyka” Rodziewiczówny z komentarzem Hieronima (Rps akc. 8306, mf. 74054). Rekordy Ossolineum
--    (inw. 14550/II, 14568–14570/II, 15443/II, 15444/II, 15820/II) potwierdzają opis z porcji 69. Żaden rękopis nie jest
--    zdigitalizowany (brak linków w katalogu, brak w Polonie). Druki pośmiertne: Karta 87 (2016) s. 12–19 „Obieranie dworu”
--    (Mutwica), Glaukopis 29 (2013) s. 250–281 „Jak liść wichrem gnany” (Polesie 1939), Notatnik Janowiecki 14 (2005/2007)
--    s. 247–252, ukraiński przekład „Історія родини Тукальських-Нелюбовичів і Рівненське Полісся” cz. 1 (Równe 2011),
--    oraz M. Czeppe, „Żywot Mateusza Tukalskiego Nielubowicza dla PSB: czy jest wyjście z tego labiryntu?” (2025, s. 285–323).

insert into dokument (klucz, rodzaj, tytul, rok, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
('druk:kievskaja-starina:1904:84', 'opracowanie naukowe',
 '„Киевская старина” 1904, t. 84 (marzec), s. 413–438: „Стихотворное житіе преподобномученика Макарія, архимандрита Овруцкаго” – Józef Nielubowicz-Tukalski igumenem kupiatyckim; Dymitr Tukalski i krypta w Kupiatyczach',
 1904, 'Kijów', 'ru',
 '{"regest":"Józef Nielubowicz-Tukalski był igumenem kupiatyckim w 1646 r. (skarga hieromnicha Palemona Jewniewicza o gwałt, AWAK t. 3 s. 49), a z tej samej sprawy wynika, że także w 1645 r. Pozostał igumenem w Kupiatyczach do 1654 r., gdy został starszym wileńskiego monasteru Św. Ducha (za Czistowiczem). Za Atanazym Kalnofojskim (Paregon cudów obrazu kupiatyckiego, 1638, rozdz. VIII i IX): rody Tukalskich i Tokarewskich należą do woj. brzeskiego; Dymitr Tukalski pochował swoje dzieci w krypcie przy cerkwi monasteru kupiatyckiego. Monaster założony 1629 r. przez mnichów wileńskiego monasteru Św. Ducha. 1 II 1674 metropolita Józef Tukalski uciekł z Kaniowa do Czehrynia; zmarł 26 VII 1675.","strony":"413–432, 437–438"}'::jsonb,
 'https://archive.org/details/kievstar1904', '{}', '2026-12-31', 'browser',
 'Odczyt z warstwy OCR rocznika w IA (plik tomu marcowego). Artykuł wtórny; za źródło igumeństwa podaje AWAK t. 3 s. 49, za kryptę – Kalnofojskiego 1638 (oryginału nie czytano).'),
('katalog:bn:tukalski-nielubowicz', 'katalog biblioteczny',
 'Katalog Biblioteki Narodowej: rękopisy i druki Hieronima Tukalskiego-Nielubowicza (22 rekordy, stan 31.12.2026)',
 2026, 'Warszawa', 'pl',
 '{"rekopisy_bn":["Rps akc. 8268 – „Polesie. Utwór opisowy w IV częściach” (1952; rękopis, fotografia)","Rps 18407 III – „Monografia większej własności ziemskiej powiatu pińskiego” (Radom 1966/1967; 114 k., maszynopis i rękopis; tematy: ziemiaństwo, chłopi, mniejszości narodowe, Pińsk, Polesie 1901–1966)","Rps akc. 8713 – [Kronika korporacji akademickiej „Kujawja”] (ok. 1924–ok. 1965; ok. 300 k., z fragmentami archiwum korporacji 1924–1932 i gazetkami)","Rps akc. 8306 / mf. 74054 – odpis „Ostatniego kalendarzyka-notatnika” Marii Rodziewiczówny za 1944 r. z komentarzami Hieronima i Jadwigi Skirmunttówny (1955–1956)"],"rekopisy_ossolineum":["14550/II biografia Rodziewiczówny (1958–1968, 252 k.)","14568/II i 14569/II listy Skirmunttówny 1941–1964 z kopiami odpowiedzi Hieronima","14570/II odpisy 49 listów Rodziewiczówny (47 k.)","15443/II „Wspomnienia żołnierza” wg relacji Jana Zadruskiego (1972, III, 87 k.)","15444/II „Pół wieku wspomnień. Lata 1902–1960” (1941–1966, 9 woluminów)","15820/II „Józef Haller (monografia)” (1969, 263 k.)"],"druki":["„Obieranie dworu” – Karta nr 87 (2016) s. 12–19 (fragment wspomnień; Mutwica, dwory)","„Przemijanie ziemian” – Fundacja Ośrodka KARTA, 2016 (współautor)","„Jak liść wichrem gnany”: wspomnienia z Polesia pod okupacją sowiecką w 1939 r. – Glaukopis nr 29 (2013) s. 250–281, wstęp W. J. Muszyński","„Wspomnienia z Janowca nad Wisłą” – Notatnik Janowiecki nr 14 (2005/2007) s. 247–252, oprac. S. Zieliński","„Історія родини Тукальських-Нелюбовичів і Рівненське Полісся”, cz. 1: „Доки не сів міцно в сідло”, przeł. O. Nahorniuk, Równe 2011","„Życie Marii Rodziewiczówny” (Edipresse 2014) i „Ostatni kalendarzyk” Rodziewiczówny, wstęp i oprac. Hieronim (2014)","„Zygmunt Bolesław Zieliński: wielki żołnierz Legionów” (Kraków 2017)"],"o_rodzinie":["Maria Czeppe, „Żywot Mateusza Tukalskiego Nielubowicza dla PSB: czy jest wyjście z tego labiryntu?”, w: Staropolski parlamentaryzm i stosunki wyznaniowe. Studia ofiarowane Wojciechowi Kriegseisenowi, 2025, s. 285–323 (zakres 1730–1972)"],"digitalizacja":"Brak linków do wersji cyfrowych w katalogu BN; w Polonie (31.12.2026) brak rękopisów i druków Hieronima."}'::jsonb,
 'https://katalogi.bn.org.pl/discovery/search?query=any,contains,Tukalski-Nielubowicz&tab=LibraryCatalog&search_scope=NLOP_IZ_NZ&vid=48OMNIS_NLOP:48OMNIS_NLOP',
 '{}', '2026-12-31', 'browser',
 'Tylko opisy katalogowe – rękopisów ani druków nie czytano (prawa autorskie: autor zm. 1975). Katalog BN podaje lata życia 1902–1972; nagrobek – zm. 1975. Rekordy Ossolineum w katalogu BN odsyłają do Inwentarza rękopisów Biblioteki ZNiO t. 1–20 (1948–2016).');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz from dokument d join (values
  ('druk:kievskaja-starina:1904:84', 'jozef-tukalski-nielubowicz-metropolita', 'wzmianka', 'prawdopodobne',
   'Igumen kupiatycki 1645–1646 i do 1654 r., potem starszy monasteru wileńskiego; ucieczka z Kaniowa 1 II 1674; zm. 26 VII 1675 (opracowanie, za AWAK t. 3).'),
  ('druk:kievskaja-starina:1904:84', 'dymitr-nielubowicz-tukalski', 'wzmianka', 'prawdopodobne',
   'Za Kalnofojskim (1638): Dymitr Tukalski pochował dzieci w krypcie cerkwi monasteru kupiatyckiego – tego, w którym jego syn Józef był mnichem i igumenem. Imię, monaster i pow. piński/woj. brzeskie się zgadzają.'),
  ('katalog:bn:tukalski-nielubowicz', 'hieronim-tukalski-nielubowicz', 'autor', 'pewne',
   'Autor rękopisów w BN (Rps akc. 8268, Rps 18407 III, Rps akc. 8713) i Ossolineum oraz druków pośmiertnych 2007–2017.'),
  ('katalog:bn:tukalski-nielubowicz', 'mateusz-tukalski-nielubowicz', 'wzmianka', 'pewne',
   'Artykuł M. Czeppe (2025) o biogramie Mateusza dla PSB, zakres 1730–1972.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 116 („Kijewskaja Starina” 1904, t. 84): igumen kupiatycki w 1645–1646 (skarga hieromnicha Palemona Jewniewicza, AWAK t. 3 s. 49) i do 1654 r., potem starszy monasteru Św. Ducha w Wilnie; 1 II 1674 uciekł z Kaniowa do Czehrynia; zm. 26 VII 1675. W Kupiatyczach mógł poznać przyszłego św. Makarego Tokarewskiego, który był tam igumenem po nim.'
  where id = 'jozef-tukalski-nielubowicz-metropolita';

update osoba set uwagi = uwagi || ' Porcja 116: według Kalnofojskiego (1638), cytowanego w „Kijewskiej Starinie” 1904, „Dymitr Tukalski” pochował swoje dzieci w krypcie cerkwi monasteru kupiatyckiego (pow. piński), a Tukalscy należeli do szlachty woj. brzeskiego – zapewne rodzeństwo metropolity zmarłe w dzieciństwie przed 1638 r.'
  where id = 'dymitr-nielubowicz-tukalski';

update osoba set uwagi = uwagi || ' Porcja 116 (katalog BN): w BN są jego rękopisy „Polesie. Utwór opisowy w IV częściach” (1952, Rps akc. 8268), „Monografia większej własności ziemskiej powiatu pińskiego” (Radom 1966/1967, Rps 18407 III) i kronika korporacji „Kujawja” (Rps akc. 8713); nic nie jest zdigitalizowane. Druki pośmiertne: „Obieranie dworu” (Karta 87, 2016 – o Mutwicy), „Jak liść wichrem gnany” (Glaukopis 29, 2013 – Polesie 1939), wspomnienia z Janowca (2007) i ukraiński przekład historii rodziny (Równe 2011).'
  where id = 'hieronim-tukalski-nielubowicz';

update dokument set uwagi = uwagi || ' Porcja 116: katalog BN (rekordy Ossolineum) potwierdza numery inwentarzowe i objętość; „Pół wieku wspomnień” – 9 woluminów, 1941–1966.'
  where klucz = 'ossolineum:rkp:tukalski-nielubowicz';

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
(83, 'hieronim-tukalski-nielubowicz', 'Co o przodkach podają druki Hieronima: ukraiński przekład „Історія родини Тукальських-Нелюбовичів” (Równe 2011) i „Obieranie dworu” (Karta 87, 2016)?',
 'Wypożyczyć lub obejrzeć w czytelni BN (Karta: P.261969 A) i bibliotekach w Równem; wypisać tylko fakty (prawa autorskie). Także artykuł M. Czeppe 2025 (s. 285–323) – czy rozwiązuje rodowód Mateusza.', 1, 'otwarte');
