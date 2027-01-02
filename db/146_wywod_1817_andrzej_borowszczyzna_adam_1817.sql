-- Porcja 146 (2.01.2027): odczyt rękopisu wywodu 1817 (AGAD 1/399/0/-/468, skany 3–7), Kuryer Litewski 1817 nr 38, Kraushar.
-- 1) Wywód 1817, s. 4–5: Kazimierz (chrz. 4 III 1755 w Mizgierach, syn Jana-Aleksandra i Petroneli z Mizgierów), rotmistrz
--    słonimski od 1778, żony: Antonina z Chodorowiczów (1788) i Aniela (1808). 5 X 1808 kupił folwark Borowszczyznę
--    (pow. słonimski) od „UUr. Andrzeja y Scholastyki Nielubowiczów” (zeznane w grodzie słonimskim 15 X 1808).
--    Synowie Kazimierza: Szymon, Adam, Aleksander, Ksawery, Jan – ANDRZEJA WŚRÓD NICH NIE MA. Bracia Kazimierza Jan i Jerzy
--    zmarli bezpotomnie. Andrzej nie należy więc do potomstwa Wawrzyńca Adamowicza, które wywodziło się w 1817 r.
--    Czy to ten sam Andrzej co rotmistrz woj. nowogródzkiego z 1836 r. (pytanie 92) – niepewne (zgadza się tylko imię,
--    nazwisko i region dawnego woj. nowogródzkiego).
-- 2) KOREKTA porcji 68 i 145: według s. 5–6 rękopisu pięciu synów (Joachim 1785, Józef 1790, Jan 1792, Ignacy 8 II 1794,
--    Wincenty 1798) miał ANTONI Janowicz (chrz. 18 V 1753), a Karol Janowicz (chrz. 3 XI 1748) jednego syna, Wincentego.
--    Ignacy, regent słonimski, jest więc synem Antoniego, nie Karola. Stan 1817 (s. 6): Joachim – były regent grodzki
--    słonimski, adwokat subselliów słonimskich; Józef – registrator kolegialny; Jan – regent dekretowy grodzki słonimski;
--    Ignacy – regent aktowy sądu grodzkiego słonimskiego (kredens 16 XII 1813); wszyscy posiadają części folwarku Mosuryna.
-- 3) Kuryer Litewski 1817 nr 38, Dodatek drugi (Wilno, 11 V 1817): sąd taksatorsko-exdywizorski „z WWJJPanów Wiktorego Ordy,
--    Stefana Terleckiego, Adama Nielubowicza, Urzędników Ziem. Ptu Pińskiego”, ad fundum Wólki Dostojewskiej (majątek
--    Mikołaja Czaplica) – Adam, podsędek piński.
-- 4) Kraushar, TWPN ks. 3 t. 2 (1904), s. 353 (relacja hr. Sierakowskiego): „rękopism Puławskiego (przez Nielubowicza Czackiemu
--    odkazany)” – „odkazany” = zapisany (testamentem); bez imienia. Przemawia raczej za samym Mateuszem niż za synem (pytanie 93).

update dokument set obrazy = '{/skany/agad_1-399-468_s1.jpg,/skany/agad_1-399-468_s4_mateusz_kazimierz_rotmistrz.jpg,/skany/agad_1-399-468_s5_andrzej_scholastyka_borowszczyzna.jpg,/skany/agad_1-399-468_s6_ignacy_regent.jpg}',
  uwagi = coalesce(uwagi, '') || ' Porcja 146: odczytane skany 3–7 rękopisu. S. 4–5: Kazimierz (chrz. 4 III 1755, Mizgiery), rotmistrz słonimski 1778; 5 X 1808 kupił folwark Borowszczyznę od „UUr. Andrzeja y Scholastyki Nielubowiczów”; synowie Kazimierza: Szymon, Adam, Aleksander, Ksawery, Jan. S. 5–6: pięciu synów (Joachim, Józef, Jan, Ignacy, Wincenty) miał Antoni Janowicz (ur. 1753), a Karol (ur. 1748) – jednego, Wincentego (korekta wcześniejszego streszczenia). S. 7: decyzja deputacji – wpis do VI części księgi szlacheckiej guberni grodzieńskiej; podpisy: Kalikst Mierzejewski, Franciszek Pancerzyński, Jan Tukałło, Antoni Lisowski, Franciszek Gołubiński.'
  where klucz = 'agad:1-399-0-468';

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:500bbd94-1279-4407-8093-232dde209cae:d2', 'obwieszczenie prasowe',
   'Kuryer Litewski 1817, nr 38, Dodatek drugi (Wilno, 11 maja 1817): ogłoszenie sądu taksatorsko-exdywizorskiego w sprawie Wólki Dostojewskiej (pow. piński)', 1817, null, null, 'Wilno', 'polski',
   '{"tekst":"Sąd Taxatorsko-Exdywizorski, w Komplecie złożony z WWJJPanów Wiktorego Ordy, Stefana Terleckiego, Adama Nielubowicza Urzędników Ziem. Ptu Pińskiego, ad fundum Wólki Dostojewskiey maiątku dziedzicznego W. Mikołaja Czaplica Strażn. Ptu Owruckiego, w Ptcie Pińskim Gubernii Mińskiey leżącego, w terminie z odroczenia przypadłym zjechawszy, Sądy Exdywizorskie rezolucyą na dniu 17 Apr. roku 1817 zapadłą do dnia 25 Junii tegoż roku odłożył […]","podpis":"Ignacy Wiszniewski Por. b. W. Pollgo"}',
   'https://polona.pl/item-view/500bbd94-1279-4407-8093-232dde209cae?page=2',
   '{/skany/polona_kuryer_litewski_1817_nr38_dodatek2_adam_exdywizor.jpg}', '2027-01-02 16:12+01', 'browser',
   'Domena publiczna (BN). To samo ogłoszenie powtórzone w nr 39, s. 4 (uuid c780ee43…). Sędziowie to urzędnicy ziemscy powiatu pińskiego; Adam był wtedy podsędkiem pińskim (Kalendarzyk 1818).'),
  ('polona:4d9eb049-25e5-4b5c-b04f-6ef552815f02:s353', 'opracowanie',
   'A. Kraushar, Towarzystwo Warszawskie Przyjaciół Nauk 1800–1832, ks. 3 t. 2 (1904), s. 353: relacja hr. Sierakowskiego o rękopisach Naruszewicza', 1904, null, null, 'Kraków–Warszawa', 'polski',
   '{"tekst":"O tem raport w deputacyi zrobiłem i przekonałem się, że rękopism Puławskiego (przez Nielubowicza Czackiemu odkazany) był jedynie najpierwszym zbiorem wypisów z autorów, z których dopiero autor szyk rzeczy, krytykę swą i rozumowanie przenikłe osnowywał, w później przepisywanych, a w posiadaniu moim znajdujących się raptularzach."}',
   'https://polona.pl/item-view/4d9eb049-25e5-4b5c-b04f-6ef552815f02?page=364',
   '{/skany/polona_kraushar_twpn_1904_s353_rekopis_odkazany.jpg}', '2027-01-02 16:13+01', 'browser',
   'Domena publiczna (BN; autor zm. 1931). Skan 365 = s. 353. „Rękopism Puławskiego” = rękopis Naruszewicza (początki historii Polski) w zbiorach puławskich, który Czacki dostał od Nielubowicza. „Odkazany” = zapisany w testamencie – imienia brak.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz from dokument d join (values
  ('agad:1-399-0-468', 'andrzej-tukalski-nielubowicz-rotmistrz', 'wzmianka', 'niepewne',
   'Rękopis wywodu, s. 5: „Prawo Wieczysto Przedażne od UUr. Andrzeja y Scholastyki Nielubowiczów na Folwark Borowszczyznę w Powiecie Słonimskim” dla Kazimierza i Anieli, 5 X 1808. Andrzej z 1808 r. nie jest synem Kazimierza ani potomkiem Wawrzyńca wymienionym w wywodzie. Utożsamienie z rotmistrzem woj. nowogródzkiego z 1836 r. opiera się tylko na imieniu i regionie (pow. słonimski należał do woj. nowogródzkiego).'),
  ('polona:500bbd94-1279-4407-8093-232dde209cae:d2', 'adam-tukalski-nielubowicz', 'wzmianka', 'prawdopodobne',
   'Adam Nielubowicz, urzędnik ziemski powiatu pińskiego, w sądzie exdywizorskim (1817) – zgadza się z podsędkiem pińskim Adamem (Kalendarzyk 1818) i exdywizorem z Kuryera 1817 nr 95 (porcja 113): imię, urząd i powiat.'),
  ('polona:4d9eb049-25e5-4b5c-b04f-6ef552815f02:s353', 'mateusz-tukalski-nielubowicz', 'wzmianka', 'prawdopodobne',
   'Rękopis Naruszewicza „przez Nielubowicza Czackiemu odkazany” – Mateusz był pomocnikiem Naruszewicza i informatorem Czackiego (porcje 74, 144); imienia w tekście brak.')
) as x(klucz, osoba, rola, pewnosc, uz) on d.klucz = x.klucz;

update osoba set uwagi = uwagi || ' Porcja 146: w rękopisie wywodu 1817 (AGAD, s. 5) „UUr. Andrzej y Scholastyka Nielubowiczowie” sprzedają 5 X 1808 folwark Borowszczyznę (pow. słonimski) Kazimierzowi, rotmistrzowi słonimskiemu. Andrzeja nie ma wśród synów Kazimierza (Szymon, Adam, Aleksander, Ksawery, Jan) ani wśród innych wywodzących się w 1817 r. Czy to ten sam Andrzej – niepewne; jeśli tak, miał żonę Scholastykę i do 1808 r. majątek w pow. słonimskim.'
  where id = 'andrzej-tukalski-nielubowicz-rotmistrz';

update osoba set uwagi = uwagi || ' Porcja 146 – korekta porcji 145: według rękopisu wywodu 1817 (s. 5–6) regent słonimski Ignacy (ur. 8 II 1794) jest synem Antoniego Janowicza (ur. 1753), nie Karola. Kraushar (TWPN 1904, s. 353): rękopis Naruszewicza „przez Nielubowicza Czackiemu odkazany”, czyli zapisany w testamencie – raczej przez samego Mateusza.'
  where id = 'mateusz-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' Porcja 146: Kuryer Litewski 1817 nr 38, Dodatek drugi (11 V 1817) – „Adam Nielubowicz”, jeden z urzędników ziemskich pow. pińskiego w sądzie exdywizorskim Wólki Dostojewskiej (majątek Mikołaja Czaplica).'
  where id = 'adam-tukalski-nielubowicz';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 146 – korekta: Ignacy to syn Antoniego Janowicza (ur. 1753), nie Karola (rękopis wywodu 1817, s. 5–6). W 1817 r. Joachim był adwokatem, Józef registratorem kolegialnym, Jan regentem dekretowym, a Ignacy regentem aktowym grodu słonimskiego.'
  where id = 70;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 146: synowie Kazimierza w wywodzie 1817 to Szymon, Adam, Aleksander, Ksawery i Jan – Andrzeja brak. Jest natomiast „Andrzej y Scholastyka Nielubowiczowie”, którzy 5 X 1808 sprzedali Kazimierzowi folwark Borowszczyznę (pow. słonimski). Dalej: księgi grodzkie słonimskie 1808 (NIAB Grodno), akta szlacheckie mińskie (NGAB f. 319) – czy Andrzej wywodził się osobno.'
  where id = 92;

update pytanie set jak_sprawdzic = jak_sprawdzic || ' Porcja 146: Kraushar (TWPN ks. 3 t. 2, 1904, s. 353, relacja Sierakowskiego): rękopis „przez Nielubowicza Czackiemu odkazany” – „odkazany” = zapisany testamentem, co wskazuje raczej na samego Mateusza niż na syna; imienia brak.'
  where id = 93;
