-- Porcja 153 (2.01.2027): Tomasz Nielubowicz (ok. 1813–1854), emigrant i towiańczyk – to NIE brat Mateusza (pytanie 94).
-- „Czas” nr 196, 29 VIII 1933, s. 2, „Odkrycie listu Słowackiego o towianiźmie” (za H. Więckowską, Przegląd Współczesny
-- nr 135–136, 1933): ur. ok. 1813 w Mostołowiczach pod Grodnem; 1831 podchorąży 13 pułku ułanów; na emigracji w dep.
-- Eure-et-Loir; 1842 w Chartres „dyrektorem wyrobów zwierzęcych”; członek Towarzystwa Demokratycznego Polskiego; od 1842
-- w Kole Sprawy Bożej Towiańskiego (siódemka ósma Słowackiego); list Słowackiego do niego, Paryż 8 IV 1843; zm. 1854
-- w szpitalu paryskim, w nędzy. 7 listów towiańczyków do niego w zbiorach batignolskich BN (rkps 2413).
-- Wyborca „Tomasz Nielubowicz” na sejmiku grodzieńskim 1831 (porcja 152) to zapewne on (Grodzieńskie, 1831).
-- Związek z Tukalskimi-Nielubowiczami z Pińska nieznany – osoba NIEPOŁĄCZONA z drzewem.
-- Przy okazji: Rocznik Tow. Hist.-Lit. w Paryżu 1867, s. 342 – „Maciej Tykalski-Nielubowicz” z pow. pińskiego w Komitecie
-- Mińskim 1858 = Матвѣй Адамовичъ (Mateusz Julian, syn Adama) – polskie potwierdzenie porcji 140.

delete from dowod where osoba = 'tomasz-tukalski-nielubowicz-1755'
  and dokument = (select id from dokument where klucz = 'ia:dyaryuszsejmuzr06pola:s385');

insert into osoba (id, imie, nazwisko, plec, ur_rok, ur_okolo, zg_rok, zg_miejsce, rod, pewnosc, uwagi) values
  ('tomasz-nielubowicz-1813', 'Tomasz', 'Nielubowicz', 'M', 1813, true, 1854, 'paryz', '{tukalski}', 'prawdopodobne',
   'Ur. ok. 1813 w Mostołowiczach pod Grodnem. 1831 podchorąży 13 pułku ułanów (powstanie listopadowe); 8 VIII 1831 głosował na sejmiku województwa grodzieńskiego. Emigrant we Francji (dep. Eure-et-Loir), od 1842 w Chartres „dyrektor wyrobów zwierzęcych”; członek Towarzystwa Demokratycznego Polskiego. Od 1842 towiańczyk w Kole Sprawy Bożej (siódemka ósma, której stróżem był Juliusz Słowacki); list Słowackiego do niego, Paryż 8 IV 1843; listy D. Iwanowskiego, Gutta, A. Kołyski (BN, zbiory batignolskie rkps 2413). Zm. 1854 w szpitalu w Paryżu, w nędzy. Pokrewieństwo z Tukalskimi-Nielubowiczami z Pińska NIEZNANE – bez połączenia z drzewem (pytanie 94).');

insert into dokument (klucz, rodzaj, tytul, rok, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:8aabd332-8e73-4630-b546-c62e5a4e919c:s2', 'gazeta',
   '„Czas” (Kraków) nr 196, 29 VIII 1933, s. 2: „Odkrycie listu Słowackiego o towianiźmie” – biografia Tomasza Nielubowicza i list Słowackiego z 8 IV 1843', 1933, 'Kraków', 'polski',
   '{"tekst":"Wiemy, że Nielubowicz urodził się w Mostołowiczach pod Grodnem ok. 1813 r., a w roku 1831 odbył jako młodziutki chłopak w 13 pułku ułanów w stopniu podchorążego. We Francji osiada na emigracji w departamencie Eure et Loire … W roku 1842 przenosi się do Chartres, gdzie zostaje „dyrektorem wyrobów zwierzęcych” … Nielubowicz żyje jeszcze lat 11 i umiera w r. 1854 w szpitalu paryskim w nędzy. … W zbiorach batignolskich Bibljoteki Narodowej nr. 2413 zachowało się siedem listów towiańczyków do Nielubowicza."}',
   'https://polona.pl/preview/8aabd332-8e73-4630-b546-c62e5a4e919c',
   '{/skany/polona_czas_1933_nr196_s2_list_slowackiego_nielubowicz.jpg}', '2027-01-02 17:45+01', 'browser',
   'Polona, domena publiczna. Streszcza artykuł H. Więckowskiej, „Z propagandy towianistycznej w Towarzystwie Demokratycznem Polskiem”, Przegląd Współczesny nr 135–136 (1933), s. 212 (za bibliografią Pamiętnika Literackiego 1935).'),
  ('ia:NDIGCZAS029070_82210701:s342', 'opracowanie',
   'Rocznik Towarzystwa Historyczno-Literackiego w Paryżu, rok 1867 (Paryż 1868), s. 342: „Zniesienie poddaństwa” – skład komitetów gubernialnych 1858', 1868, 'Paryż', 'polski',
   '{"tekst":"W Mińsku: prezes, marsz. gub. Ludwik Słotwiński; członkowie: … pińskiego, Aleksander Skirmunt i Maciej Tykalski-Nielubowicz …"}',
   'https://archive.org/details/jbc.bj.uj.edu.pl.NDIGCZAS029070_82210701',
   '{/skany/ia_rocznik_thl_paryz_1867_komitety_1858_tukalski.jpg}', '2027-01-02 17:35+01', 'api',
   'Internet Archive (kopia JBC), domena publiczna.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.o, x.r, x.p::pewnosc, x.u from dokument d join (values
  ('ia:dyaryuszsejmuzr06pola:s385', 'tomasz-nielubowicz-1813', 'wymieniony', 'prawdopodobne', 'Wyborca na sejmiku grodzieńskim 8 VIII 1831 – zgadza się imię, nazwisko, Grodzieńskie i rok 1831 (Tomasz urodzony pod Grodnem, w 1831 w wojsku)'),
  ('polona:8aabd332-8e73-4630-b546-c62e5a4e919c:s2', 'tomasz-nielubowicz-1813', 'wymieniony', 'pewne', 'Biografia: ur. ok. 1813 pod Grodnem, 1831 podchorąży, emigrant, towiańczyk, zm. 1854 w Paryżu'),
  ('ia:NDIGCZAS029070_82210701:s342', 'mateusz-julian-tukalski-nielubowicz', 'wymieniony', 'prawdopodobne', '„Maciej Tykalski-Nielubowicz”, członek Komitetu Mińskiego 1858 z pow. pińskiego = Матвѣй Адамовичъ z Sbornika (porcja 140)')
) as x(k, o, r, p, u) on d.klucz = x.k;

update osoba set uwagi = regexp_replace(uwagi, ' Dalsze losy nieznane; możliwy ojciec Aloizego \(pytanie 82\)\.', ' Dalsze losy nieznane; możliwy ojciec Aloizego (pytanie 82). Tomasz Nielubowicz ur. ok. 1813 pod Grodnem (emigrant, towiańczyk) to inna osoba.')
  where id = 'tomasz-tukalski-nielubowicz-1755';

update osoba set uwagi = uwagi || ' Porcja 153: Rocznik Tow. Hist.-Lit. w Paryżu 1867, s. 342 – „Maciej Tykalski-Nielubowicz” z pow. pińskiego w Komitecie Mińskim 1858 (polska wersja tej samej listy).'
  where id = 'mateusz-julian-tukalski-nielubowicz';

update pytanie set osoba = 'tomasz-nielubowicz-1813',
  tresc = 'Czyim synem był Tomasz Nielubowicz (ur. ok. 1813 w Mostołowiczach pod Grodnem, zm. 1854 w Paryżu), emigrant i towiańczyk – i czy należał do Tukalskich-Nielubowiczów?',
  jak_sprawdzic = jak_sprawdzic || ' Porcja 153: „Czas” nr 196/1933 s. 2 – ur. ok. 1813 Mostołowicze pod Grodnem, 1831 podchorąży 13 p. ułanów, Chartres 1842, zm. 1854 w Paryżu; NIE jest bratem Mateusza. Dalej: H. Więckowska, Przegląd Współczesny nr 135–136 (1933) – pełny artykuł; BN rkps 2413 (zbiory batignolskie, 7 listów); księgi parafii katolickiej obejmującej Mostołowicze (gub. grodzieńska) ok. 1813; spisy emigrantów w Eure-et-Loir (Archives départementales, zasiłki dla uchodźców polskich); akt zgonu 1854 (Archives de Paris, rekonstruowane akta stanu cywilnego).'
  where id = 94;
