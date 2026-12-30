-- Porcja 80 (30.12.2026): dzieci Kazimierza i Edyty z Ratyńskich – szukane, nie znalezione. Znaleziona za to Marta,
-- druga córka Aleksandra i Heleny z Młodzianowskich (siostra Ireny).
--  * FamilySearch (indeks Pińska, kolekcja 4158550): brak dzieci Kazimierza („Тукальский”/„Нелюбович” + ojciec Казимир, matka Эдита),
--    brak Edyty Ratyńskiej, brak Marty. Geneteka: brak ślubu Chrzanowski × Tukalska (Warszawa 1905–1923),
--    brak urodzenia Marty (mazowieckie 1880–1895).
--  * Polona: Kurjer Warszawski 293/1911 s. 4 – ślub Marty z Rafałem Chrzanowskim (Warszawa, św. Andrzej, sobota 21 X 1911).
--    Rodzice Aleksander i Helena z Młodzianowskich, „właściciele Droblina w ziemi siedleckiej”.
--  * Rzeczpospolita 184/1922 s. 5 – 26 VI 1922 w Paryżu drugi ślub „pani Marty z Tukalskich-Nielubowiczów Chrzanowskiej”
--    z Lucienem Caumeau, konsulem francuskim. Wątek paryski pasuje do „Panicza Włodzia” Hieronima
--    („Droga do Poczapowa prowadzi przez Kijów – Paryż – Warszawę”). Marta to druga kandydatka na bohaterkę „Malwy”.

insert into osoba (id, imie, nazwisko, nazwisko_rodowe, plec, zyje, rod, pewnosc, ur_data, ur_rok, ur_okolo, ur_miejsce, ur_miejsce_pewne, zg_data, zg_rok, zg_miejsce, uwagi) values
  ('marta-tukalska-nielubowicz', 'Marta', 'Caumeau', 'Tukalska-Nielubowicz', 'K', false, '{tukalski}', 'pewne', null, null, false, null, false, null, null, null,
   'Córka Aleksandra T.-N. i Heleny z Młodzianowskich, siostra Ireny (ur. 1890). Data urodzenia nieznana (ślub 1911 – ur. zapewne ok. 1885–1893). 1) ∞ 21 X 1911 w Warszawie (kościół św. Andrzeja, ślubu udzielił ks. kanonik Hipolit Skimborowicz) Rafała Chrzanowskiego, właściciela Skaszewa w pow. pułtuskim, syna Mieczysława Chrzanowskiego z Mie…nicy (Kurjer Warszawski 293/1911). 2) ∞ 26 VI 1922 w Paryżu Luciena Caumeau, konsula francuskiego, jako „pani Marta z Tukalskich-Nielubowiczów Chrzanowska” (Rzeczpospolita 184/1922) – pierwsze małżeństwo zakończyło się więc przed 1922 (śmierć męża albo unieważnienie). Druga kandydatka na „stryjeczną siostrę” z powieści Hieronima (pytanie 68). Możliwy trop: „p. Caumeau, delegat rządu francuskiego” przy Liceum Francuskim C. Szydłowskiej w Wilnie 1922–1926 (Kurjer Wileński 202/1926) – imienia brak, więc identyfikacja niepewna.'),
  ('rafal-chrzanowski', 'Rafał', 'Chrzanowski', null, 'M', false, '{tukalski}', 'pewne', null, null, false, null, false, null, null, null,
   'Właściciel Skaszewa w pow. pułtuskim, syn Mieczysława Chrzanowskiego (b. radcy komitetu Towarzystwa Kredytowego Ziemskiego). Pierwszy mąż Marty T.-N. (ślub 1911). Przed 1922 r. Marta była już wolna (zmarł albo małżeństwo rozwiązano) – nie sprawdzone.'),
  ('lucien-caumeau', 'Lucien', 'Caumeau', null, 'M', false, '{tukalski}', 'pewne', null, null, false, null, false, null, null, null,
   'Konsul francuski, drugi mąż Marty z Tukalskich-Nielubowiczów Chrzanowskiej (ślub 26 VI 1922 w Paryżu, Rzeczpospolita 184/1922). Może ten sam „p. Caumeau, delegat rządu francuskiego” w Wilnie 1922–1926 (Kurjer Wileński 202/1926) – niepewne.');

insert into rodzic (dziecko, rodzic, pewnosc, uzasadnienie) values
  ('marta-tukalska-nielubowicz', 'aleksander-tukalski-nielubowicz', 'pewne', 'Kurjer Warszawski 293/1911: „córką pp. Aleksandra i Heleny z Młodzianowskich Tukalskich-Nielubowiczów” – imiona obojga rodziców i nazwisko matki zgadzają się z aktem chrztu Ireny 19/1891.'),
  ('marta-tukalska-nielubowicz', 'helena-mlodzianowska', 'pewne', 'Kurjer Warszawski 293/1911 (jw.).');

insert into malzenstwo (a, b, data, rok, miejsce, kolejnosc_b, pewnosc, uwagi) values
  ('rafal-chrzanowski', 'marta-tukalska-nielubowicz', '1911-10-21', 1911, 'warszawa', 1, 'pewne', 'Kościół św. Andrzeja w Warszawie, „w sobotę” przed 23 X 1911 (= 21 X); ks. kanonik Hipolit Skimborowicz; bp Zdzitowiecki przysłał błogosławieństwo telegraficznie (Kurjer Warszawski 293/1911).'),
  ('lucien-caumeau', 'marta-tukalska-nielubowicz', '1922-06-26', 1922, null, 2, 'pewne', 'Paryż, 26 VI 1922 (Rzeczpospolita 184/1922, „Osobiste”).');

insert into dokument (klucz, rodzaj, tytul, rok, nr_aktu, parafia, miejscowosc, jezyk, tresc, url, obrazy, pobrano, tryb_pozyskania, uwagi) values
  ('polona:kurjer-warszawski:1911:293:s4', 'wzmianka prasowa',
   'Kurjer Warszawski R. 91, nr 293 (23 X 1911), s. 4, „Osobiste”: ślub Rafała Chrzanowskiego z Martą Tukalską-Nielubowiczówną', 1911, null, 'Warszawa św. Andrzej', 'Warszawa', 'polski',
   '{"tekst":"W sobotę, w kościele św. Andrzeja (pp. kanoniczek) ks. kanonik Hipolit Skimborowicz pobłogosławił związek małżeński p. Rafała Chrzanowskiego, właściciela Skaszewa w pow. pułtuskim, syna p. Mieczysława Chrzanowskiego z Mie[…]nicy, b. radcy komitetu Tow. kredytowego ziemskiego, z panną Martą Tukalską-Nielubowiczówną, córką pp. Aleksandra i Heleny z Młodzianowskich Tukalskich-Nielubowiczów, właścicieli Droblina w ziemi siedleckiej. J. E. ks. biskup Zdzitowiecki, nie mogąc przybyć z powodu niedomagania, przysłał nowożeńcom telegraficznie swoje błogosławieństwo pasterskie."}',
   'https://polona.pl/item-view/843890b4-44eb-474a-93b1-bd5a32519a2d?page=3', '{polona_kw1911_293_s4_slub_marty.jpg}', '2026-12-30 20:40+01', 'browser',
   'Wycinek z obrazu IIIF Polony (skan 4). Nazwa majątku teściów odczytana ze skanu: „Droblina” (mianownik zapewne Droblin).'),
  ('polona:rzeczpospolita:1922:184:s5', 'wzmianka prasowa',
   'Rzeczpospolita R. 3, nr 184 (8 VII 1922), s. 5, „Osobiste”: ślub Marty z Tukalskich-Nielubowiczów Chrzanowskiej z Lucienem Caumeau w Paryżu', 1922, null, null, 'Paryż', 'polski',
   '{"tekst":"26 czerwca r. b. odbył się ślub w Paryżu pani Marty z Tukalskich-Nielubowiczów Chrzanowskiej z p. Lucien Caumeau, konsulem francuskim."}',
   'https://polona.pl/item-view/f460b8ac-24f9-4b28-973b-a5693d4f3590?page=4', '{polona_rzeczpospolita1922_184_s5_slub_marty.jpg}', '2026-12-30 20:41+01', 'browser',
   'Wycinek z obrazu IIIF Polony (skan 5, strona oznaczona „3” w druku). OCR zniekształca nazwisko („C.mm-eau”); odczyt „Caumeau” ze skanu.'),
  ('polona:kurjer-wilenski:1926:202', 'wzmianka prasowa',
   'Kurjer Wileński R. 3, nr 202 (2 IX 1926): ogłoszenie Francuskiego Liceum C. Szydłowskiej w Wilnie („przy współdziałaniu Delegata rządu francuskiego p. Caumeau”)', 1926, null, null, 'Wilno', 'polski',
   '{"tekst":"Francuskie Liceum C. Szydłowskiej ist. od r. 1922 przy współdziałaniu Delegata rządu francuskiego p. CAUMEAU, w Wilnie ul. Mickiewicza 11."}',
   'https://polona.pl/item-view/f0e7175f-b505-4b5e-89d7-e34c7c75a1ad?page=0', '{}', '2026-12-30 20:44+01', 'browser',
   'Odczyt z warstwy OCR. Bez imienia – identyfikacja z Lucienem Caumeau niepewna.');

insert into dowod (dokument, osoba, rola, pewnosc, uzasadnienie)
select d.id, x.osoba, x.rola, x.pewnosc::pewnosc, x.uz
from dokument d
join (values
  ('polona:kurjer-warszawski:1911:293:s4', 'marta-tukalska-nielubowicz', 'panna młoda', 'pewne', 'Imię, nazwisko i oboje rodzice.'),
  ('polona:kurjer-warszawski:1911:293:s4', 'rafal-chrzanowski', 'pan młody', 'pewne', 'Wymieniony z imienia, majątku i ojca.'),
  ('polona:kurjer-warszawski:1911:293:s4', 'aleksander-tukalski-nielubowicz', 'ojciec panny młodej', 'pewne', 'Aleksander i Helena z Młodzianowskich – ta sama para co w akcie chrztu Ireny 1891.'),
  ('polona:kurjer-warszawski:1911:293:s4', 'helena-mlodzianowska', 'matka panny młodej', 'pewne', 'jw.'),
  ('polona:rzeczpospolita:1922:184:s5', 'marta-tukalska-nielubowicz', 'panna młoda (wdowa lub rozwiedziona)', 'pewne', 'Imię, nazwisko rodowe i nazwisko pierwszego męża (Chrzanowska) zgadzają się z 1911.'),
  ('polona:rzeczpospolita:1922:184:s5', 'lucien-caumeau', 'pan młody', 'pewne', 'Wymieniony z imienia i urzędu.'),
  ('polona:kurjer-wilenski:1926:202', 'lucien-caumeau', 'wzmianka (delegat rządu francuskiego w Wilnie)', 'niepewne', 'Samo nazwisko i francuska służba państwowa; brak imienia.')
) as x(klucz, osoba, rola, pewnosc, uz) on x.klucz = d.klucz;

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 80): w 1911 r. Aleksander i Helena byli „właścicielami Droblina w ziemi siedleckiej” (Kurjer Warszawski 293/1911); druga córka Marta (∞ 1911 Rafał Chrzanowski, ∞ 1922 w Paryżu Lucien Caumeau).'
where id = 'aleksander-tukalski-nielubowicz';

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 80): miała siostrę Martę (∞ 1911 Chrzanowski, ∞ 1922 Caumeau). Rodzice w 1911 – właściciele Droblina w ziemi siedleckiej.'
where id = 'irena-tukalska-nielubowicz';

update osoba set uwagi = uwagi || ' 30.12.2026 (porcja 80): dzieci nie znaleziono – indeks FamilySearch Pińska (kolekcja 4158550) nie zna dzieci Kazimierza i Edyty ani samej Edyty; Polona (Edyta + Tukalska/Nielubowicz) – 0. Żył jeszcze w 1935 (Kurjer Wileński 349/1935). „P. N. Nielubowiczowa w Nienkowiczach” (Czas 190/1939) to może wdowa albo synowa.'
where id = 'kazimierz-tukalski-nielubowicz';

update pytanie set jak_sprawdzic = jak_sprawdzic || ' 30.12.2026 (porcja 80): DRUGA KANDYDATKA – Marta, siostra Ireny, ∞ 1911 Rafał Chrzanowski (Warszawa), ∞ 1922 w Paryżu Lucien Caumeau, konsul francuski. Paryż zgadza się z tytułem części „Panicza Włodzia” („Droga do Poczapowa prowadzi przez Kijów – Paryż – Warszawę”). Dzieci Kazimierza z Nienkowicz – nie znalezione.'
where id = 68;

insert into pytanie (id, osoba, tresc, jak_sprawdzic, priorytet, status) values
  (69, 'marta-tukalska-nielubowicz',
   'Marta z Tukalskich-Nielubowiczów: kiedy i gdzie się urodziła, co się stało z pierwszym mężem Rafałem Chrzanowskim (zm. przed 1922?) i jak potoczyło się jej życie we Francji z Lucienem Caumeau?',
   'Akt ślubu 1911 w parafii św. Andrzeja w Warszawie (Geneteka go nie ma – księgi w AP Warszawa / metryki.genealodzy.pl, akt 1911 – wiek i miejsce urodzenia). Chrzanowscy ze Skaszewa (pow. pułtuski) – Geneteka mazowieckie, zgony 1912–1922. Prasa francuska (Gallica – Lucien Caumeau, consul) – sprawdzić tylko domenę publiczną. Droblin w ziemi siedleckiej – położenie i hipoteka.',
   2, 'otwarte');
